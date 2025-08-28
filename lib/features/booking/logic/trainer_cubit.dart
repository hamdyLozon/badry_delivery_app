import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/booking/data/model/day_and_time_request.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/booking/data/model/trainer_schedules.dart';
import 'package:badry_flutter_app/features/booking/data/repo/trainer_repo.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerCubit extends Cubit<TrainerState> {
  final TrainerRepo _trainerRepo;
  List<DayAndTimeDataRequest> dayAndTimeData = [];
  TrainerCubit(this._trainerRepo) : super(const TrainerState.initial());

  List selectedDays = [];
  List<TrainerSchedules> trainerSchedules = [];
  late Map<int, List<int>> selectedTimesPerDay;

  void emitTrainerDataStates(int trainerId) async {
    emit(const TrainerState.getTrainerDataLoading());
    final response = await _trainerRepo.getTrainerData(
      trainerId,
    );
    response.when(
      success: (authResponse) async {
        emit(TrainerState.getTrainerDataSuccess(authResponse));
        emitAllDaysStates();
      },
      failure: (apiErrorModel) {
        emit(
          TrainerState.getTrainerDataError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitAllDaysStates() async {
    emit(const TrainerState.getAllDayesLoading());
    final response = await _trainerRepo.getAllDays();
    response.when(
      success: (daysAndTimeResponse) async {
        emit(TrainerState.getAllDayesSuccess(daysAndTimeResponse));
        emitAllTimesStates();
      },
      failure: (apiErrorModel) {
        emit(
          TrainerState.getAllDayesError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitAllTimesStates() async {
    emit(const TrainerState.getAllTimesLoading());
    final response = await _trainerRepo.getAllTimes();
    response.when(
      success: (daysAndTimeResponse) async {
        emit(TrainerState.getAllTimesSuccess(daysAndTimeResponse));
      },
      failure: (apiErrorModel) {
        emit(
          TrainerState.getAllTimesError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitBookingTrainerClinetStates() async {
    emit(const TrainerState.bookingTrainerClinetLoading());

    final userData = await SharedPrefHelper.getUser();

    if (trainerSchedules.isEmpty) {
      emit(
        TrainerState.bookingTrainerClinetError(
          ApiErrorModel(message: 'حدد مواعيدك قبل الحجز'),
        ),
      );
      return;
    }

    final response = await _trainerRepo.bookingClientTrainer(
      DayAndTimeRequest(
        clientId: userData!.user!.id,
        trainerId: trainerSchedules[0].trainerId!,
        daysAndTimeDataList: dayAndTimeData,
      ),
    );

    response.when(
      success: (bookingTrainerCliantResponse) async {
        emit(TrainerState.bookingTrainerClinetSuccess(
            bookingTrainerCliantResponse));
      },
      failure: (apiErrorModel) {
        emit(TrainerState.bookingTrainerClinetError(apiErrorModel));
        emitAllDaysStates();
        trainerSchedules = [];
      },
    );
  }

  void _addToEndIfExistsOrAppend<T>(
    List<T> list,
    T item,
    bool Function(T) match,
  ) {
    final index = list.indexWhere(match);
    if (index != -1 && index != list.length - 1) {
      list.removeAt(index);
      list.add(item);
    } else if (index == -1) {
      list.add(item);
    }
  }

  void _updateTrainerSchedules(
    DaysAndTimeData daysAndTimeData,
    List<TrainerSchedules> trainerSchedulesList,
  ) {
    trainerSchedules = trainerSchedulesList
        .where((schedule) => schedule.dayId == daysAndTimeData.id)
        .toList();
  }

  void addDay(DaysAndTimeData daysAndTimeData,
      List<TrainerSchedules> trainerSchedulesList) {
    if (trainerSchedulesList
        .any((schedule) => schedule.dayId == daysAndTimeData.id)) {
      _addToEndIfExistsOrAppend(
        selectedDays,
        daysAndTimeData,
        (d) => d.id == daysAndTimeData.id,
      );
      _updateTrainerSchedules(daysAndTimeData, trainerSchedulesList);
    }
  }

  void addTheDayAtTheEndOfTheList(
    DaysAndTimeData daysAndTimeData,
    List<TrainerSchedules> trainerSchedulesList,
  ) {
    if (trainerSchedulesList
        .any((schedule) => schedule.dayId == daysAndTimeData.id)) {
      dayAndTimeData.removeWhere((e) => e.dayId == daysAndTimeData.id);
      _addToEndIfExistsOrAppend(
        selectedDays,
        daysAndTimeData,
        (d) => d.id == daysAndTimeData.id,
      );
      _updateTrainerSchedules(daysAndTimeData, trainerSchedulesList);
    }
  }

  void removeSelectionDay(DaysAndTimeData daysAndTimeData,
      List<TrainerSchedules> trainerSchedulesList) {
    if (selectedDays.isNotEmpty && selectedDays.last.id == daysAndTimeData.id) {
      if (trainerSchedules.isNotEmpty) {
        selectedDays.removeLast();
        dayAndTimeData.removeWhere((e) => e.dayId == daysAndTimeData.id);
        trainerSchedules = [];
      } else {
        _updateTrainerSchedules(daysAndTimeData, trainerSchedulesList);
      }
    }
  }

  void removeSelectionTime(DaysAndTimeData daysAndTimeData,
      List<int> selectedTimes, int selectedDayId) {
    selectedTimes.remove(daysAndTimeData.id); // Unselect
    dayAndTimeData.removeWhere(
      (element) =>
          element.dayId == selectedDayId &&
          element.timeId == daysAndTimeData.id,
    );
  }

  void addTime(DaysAndTimeData daysAndTimeData, List<int> selectedTimes,
      int selectedDayId) {
    selectedTimes.add(daysAndTimeData.id); // Select
    dayAndTimeData.add(
      DayAndTimeDataRequest(
        dayId: selectedDayId,
        timeId: daysAndTimeData.id,
      ),
    );
  }

  bool isTrainerHasDocument(UserData userData) {
    return userData.drivingTrainingLicense != null ||
        userData.verifiedDrivingLicense != null;
  }

  Future<UserRole> getUserRole() async {
    final roleNumber = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    return UserRole.mapRole(roleNumber);
  }
}
