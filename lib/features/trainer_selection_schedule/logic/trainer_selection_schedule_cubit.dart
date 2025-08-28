import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/booking/data/model/day_and_time_request.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/data/model/trainer_schedule_body_request.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/data/repo/trainer_selection_schedule_repo.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerSelectionScheduleCubit
    extends Cubit<TrainerSelectionScheduleState> {
  final TrainerSelectionScheduleRepo _trainerSelectionScheduleRepo;
  List<DayAndTimeDataRequest> dayAndTimeDataRequest = [];
  List<TrainerSchedule> trainerSchedules = [];
  TrainerSelectionScheduleCubit(this._trainerSelectionScheduleRepo)
      : super(const TrainerSelectionScheduleState.initial());

  List selectedDays = [];
  DaysAndTimeData? selectedDay;
  late Map<int, List<int>> selectedTimesPerDay = {};

  void emitAllDaysStates() async {
    emit(const TrainerSelectionScheduleState.getAllDayesLoading());
    final response = await _trainerSelectionScheduleRepo.getAllDays();
    response.when(
      success: (daysAndTimeResponse) async {
        emit(TrainerSelectionScheduleState.getAllDayesSuccess(
            daysAndTimeResponse));
        emitAllTimesStates();
      },
      failure: (apiErrorModel) {
        emit(
          TrainerSelectionScheduleState.getAllDayesError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitAllTimesStates() async {
    emit(const TrainerSelectionScheduleState.getAllTimesLoading());
    final response = await _trainerSelectionScheduleRepo.getAllTimes();
    response.when(
      success: (daysAndTimeResponse) async {
        emit(TrainerSelectionScheduleState.getAllTimesSuccess(
            daysAndTimeResponse));
      },
      failure: (apiErrorModel) {
        emit(
          TrainerSelectionScheduleState.getAllTimesError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitSaveSelectionTimingStates() async {
    emit(const TrainerSelectionScheduleState.saveTrainerTimingLoading());
    final userData = await SharedPrefHelper.getUser();

    if (dayAndTimeDataRequest.isEmpty) {
      emit(
        TrainerSelectionScheduleState.saveTrainerTimingError(
          ApiErrorModel(message: 'حدد مواعيدك قبل الحجز'),
        ),
      );
      emitAllDaysStates();
      return;
    }

    final trainerScheduleBodyRequest = TrainerScheduleBodyRequest(
        trainerId: userData!.user!.id,
        daysAndTimeDataList: dayAndTimeDataRequest);
    final response = await _trainerSelectionScheduleRepo.saveTrainerSchedule(
        userData.user!.id, trainerScheduleBodyRequest);
    response.when(
      success: (bookingTrainerCliantResponse) async {
        emit(TrainerSelectionScheduleState.saveTrainerTimingSuccess(
            bookingTrainerCliantResponse));
      },
      failure: (apiErrorModel) {
        emit(
          TrainerSelectionScheduleState.saveTrainerTimingError(
            apiErrorModel,
          ),
        );
        emitAllDaysStates();
        trainerSchedules = [];
        selectedDay = null;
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
    List<TrainerSchedule> trainerSchedulesList,
  ) {
    selectedDay = daysAndTimeData;
    trainerSchedules = trainerSchedulesList
        .where((schedule) => schedule.dayId == daysAndTimeData.id)
        .toList();
  }

  void addDay(DaysAndTimeData daysAndTimeData,
      List<TrainerSchedule> trainerSchedulesList) {
    _addToEndIfExistsOrAppend(
      selectedDays,
      daysAndTimeData,
      (d) => d.id == daysAndTimeData.id,
    );
    selectedDay = daysAndTimeData;
    _updateTrainerSchedules(daysAndTimeData, trainerSchedulesList);
  }

  void addTheDayAtTheEndOfTheList(
    DaysAndTimeData daysAndTimeData,
    List<TrainerSchedule> trainerSchedulesList,
  ) {
    _addToEndIfExistsOrAppend(
      selectedDays,
      daysAndTimeData,
      (d) => d.id == daysAndTimeData.id,
    );
    _updateTrainerSchedules(daysAndTimeData, trainerSchedulesList);
  }

  void removeSelectionDay(DaysAndTimeData daysAndTimeData,
      List<TrainerSchedule> trainerSchedulesList) {
    if (/*selectedDays.isNotEmpty &&*/ selectedDays.last.id ==
        daysAndTimeData.id) {
      if (trainerSchedules.isNotEmpty || selectedDay != null) {
        selectedDays.removeLast();
        selectedTimesPerDay.remove(daysAndTimeData.id);
        dayAndTimeDataRequest.removeWhere((e) => e.dayId == daysAndTimeData.id);
        selectedDay = null;
        trainerSchedules = [];
      } else {
        _updateTrainerSchedules(daysAndTimeData, trainerSchedulesList);
      }
    }
  }

  void removeSelectionTime(DaysAndTimeData daysAndTimeData,
      List<int> selectedTimes, int selectedDayId) {
    selectedTimes.remove(daysAndTimeData.id);
    dayAndTimeDataRequest.removeWhere(
      (element) =>
          element.dayId == selectedDayId &&
          element.timeId == daysAndTimeData.id,
    );
  }

  void addTime(DaysAndTimeData daysAndTimeData, List<int> selectedTimes,
      int selectedDayId) {
    selectedTimes.add(daysAndTimeData.id);
    dayAndTimeDataRequest.add(
      DayAndTimeDataRequest(
        dayId: selectedDayId,
        timeId: daysAndTimeData.id,
      ),
    );
  }
}
