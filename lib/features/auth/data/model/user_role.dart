enum UserRole {
  admin(0),
  trainer(1),
  trainerClient(2),
  driver(3),
  driverClient(4);
  
  final int value;

  const UserRole(this.value);

  static Set<UserRole> mapRoles(List<int> roleIds) {
    return roleIds.map((id) {
      switch (id) {
        case 0:
          return UserRole.admin;
        case 1:
          return UserRole.trainer;
        case 2:
          return UserRole.driverClient;
        case 3:
          return UserRole.driver;
        case 4:
          return UserRole.trainerClient;
        default:
          throw Exception("Unknown role ID: $id");
      }
    }).toSet();
  }

  static UserRole mapRole(int role) {
    switch (role) {
      case 0:
        return UserRole.admin;
      case 1:
        return UserRole.trainer;
      case 2:
        return UserRole.trainerClient;
      case 3:
        return UserRole.driver;
      case 4:
        return UserRole.driverClient;
      default:
        throw Exception("Unknown role ID: $role");
    }
  }

  static int mapRoleNumber(UserRole userRole) {
    switch (userRole) {
      case UserRole.admin:
        return 0;
      case UserRole.trainer:
        return 1;
      case UserRole.trainerClient:
        return 2;
      case UserRole.driver:
        return 3;
      case UserRole.driverClient:
        return 4;
      }
  }

  static String convertRoleNumberToName(int role) {
    switch (role) {
      case 0:
        return 'إدارة التطبيق';
      case 1:
        return 'قائد مركبة';
      case 2:
        return 'عميل تجربة قيادة';
      case 3:
        return 'سائق توصيل';
      case 4:
        return 'عميل توصيل';
      default:
        throw Exception("Unknown role ID: $role");
    }
  }

  static int convertRoleNumberToRoleId(int role) {
    return role + 1;
  }
}
