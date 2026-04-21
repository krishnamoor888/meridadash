class HttpsDasbackendapiMeridahrComApiParticularUserTaskssMtm25E1035 {
    List<AllTask>? allTasks;
    List<AllTask>? completedTasks;
    List<AllTask>? pendingTasks;
    List<AllTask>? completedOnTime;
    List<AllTask>? completedAfterTime;
    Count? count;
    Count? percentage;

    HttpsDasbackendapiMeridahrComApiParticularUserTaskssMtm25E1035({
        this.allTasks,
        this.completedTasks,
        this.pendingTasks,
        this.completedOnTime,
        this.completedAfterTime,
        this.count,
        this.percentage,
    });

    HttpsDasbackendapiMeridahrComApiParticularUserTaskssMtm25E1035 copyWith({
        List<AllTask>? allTasks,
        List<AllTask>? completedTasks,
        List<AllTask>? pendingTasks,
        List<AllTask>? completedOnTime,
        List<AllTask>? completedAfterTime,
        Count? count,
        Count? percentage,
    }) => 
        HttpsDasbackendapiMeridahrComApiParticularUserTaskssMtm25E1035(
            allTasks: allTasks ?? this.allTasks,
            completedTasks: completedTasks ?? this.completedTasks,
            pendingTasks: pendingTasks ?? this.pendingTasks,
            completedOnTime: completedOnTime ?? this.completedOnTime,
            completedAfterTime: completedAfterTime ?? this.completedAfterTime,
            count: count ?? this.count,
            percentage: percentage ?? this.percentage,
        );
}

class AllTask {
    int? id;
    TaskName? taskName;
    CreatedBy? employee;
    CreatedBy? createdBy;
    String? createdDate;
    AllTaskStatus? status;
    DateTime? completedDate;

    AllTask({
        this.id,
        this.taskName,
        this.employee,
        this.createdBy,
        this.createdDate,
        this.status,
        this.completedDate,
    });

    AllTask copyWith({
        int? id,
        TaskName? taskName,
        CreatedBy? employee,
        CreatedBy? createdBy,
        String? createdDate,
        AllTaskStatus? status,
        DateTime? completedDate,
    }) => 
        AllTask(
            id: id ?? this.id,
            taskName: taskName ?? this.taskName,
            employee: employee ?? this.employee,
            createdBy: createdBy ?? this.createdBy,
            createdDate: createdDate ?? this.createdDate,
            status: status ?? this.status,
            completedDate: completedDate ?? this.completedDate,
        );
}

class CreatedBy {
    int? pk;
    Name? name;
    EmployeeId? employeeId;
    Email? email;
    int? department;
    int? position;
    DateTime? registeredDate;
    dynamic profilePic;
    CreatedByStatus? status;
    bool? blockedStatus;
    int? reportingTo;

    CreatedBy({
        this.pk,
        this.name,
        this.employeeId,
        this.email,
        this.department,
        this.position,
        this.registeredDate,
        this.profilePic,
        this.status,
        this.blockedStatus,
        this.reportingTo,
    });

    CreatedBy copyWith({
        int? pk,
        Name? name,
        EmployeeId? employeeId,
        Email? email,
        int? department,
        int? position,
        DateTime? registeredDate,
        dynamic profilePic,
        CreatedByStatus? status,
        bool? blockedStatus,
        int? reportingTo,
    }) => 
        CreatedBy(
            pk: pk ?? this.pk,
            name: name ?? this.name,
            employeeId: employeeId ?? this.employeeId,
            email: email ?? this.email,
            department: department ?? this.department,
            position: position ?? this.position,
            registeredDate: registeredDate ?? this.registeredDate,
            profilePic: profilePic ?? this.profilePic,
            status: status ?? this.status,
            blockedStatus: blockedStatus ?? this.blockedStatus,
            reportingTo: reportingTo ?? this.reportingTo,
        );
}

enum Email {
    ATHIRUPAN_MERIDATECHMINDS_COM,
    HARIKRISHNAD76_GMAIL_COM2025_05211058494284330530
}

enum EmployeeId {
    MTM24_EMP1_E,
    MTM24_EMP6_E
}

enum Name {
    ATHIRUPAN_K_K,
    DASARI_HARIKRISHNA
}

enum CreatedByStatus {
    ADMIN,
    EMPLOYEE
}

enum AllTaskStatus {
    COMPLETED_AFTER_TIME,
    COMPLETED_ON_TIME,
    OVER_DUE
}

class TaskName {
    int? id;
    String? taskName;
    int? priority;
    DateTime? createdDate;
    DateTime? dueDate;
    AllTaskStatus? status;
    String? remarks;
    String? approvedStatus;
    ApprovedBy? approvedBy;
    DateTime? approvedDate;

    TaskName({
        this.id,
        this.taskName,
        this.priority,
        this.createdDate,
        this.dueDate,
        this.status,
        this.remarks,
        this.approvedStatus,
        this.approvedBy,
        this.approvedDate,
    });

    TaskName copyWith({
        int? id,
        String? taskName,
        int? priority,
        DateTime? createdDate,
        DateTime? dueDate,
        AllTaskStatus? status,
        String? remarks,
        String? approvedStatus,
        ApprovedBy? approvedBy,
        DateTime? approvedDate,
    }) => 
        TaskName(
            id: id ?? this.id,
            taskName: taskName ?? this.taskName,
            priority: priority ?? this.priority,
            createdDate: createdDate ?? this.createdDate,
            dueDate: dueDate ?? this.dueDate,
            status: status ?? this.status,
            remarks: remarks ?? this.remarks,
            approvedStatus: approvedStatus ?? this.approvedStatus,
            approvedBy: approvedBy ?? this.approvedBy,
            approvedDate: approvedDate ?? this.approvedDate,
        );
}

class ApprovedBy {
    int? pk;
    Name? name;
    EmployeeId? employeeId;
    Email? email;
    Department? department;
    Position? position;
    DateTime? registeredDate;
    dynamic profilePic;
    CreatedByStatus? status;
    bool? blockedStatus;
    CreatedBy? reportingTo;

    ApprovedBy({
        this.pk,
        this.name,
        this.employeeId,
        this.email,
        this.department,
        this.position,
        this.registeredDate,
        this.profilePic,
        this.status,
        this.blockedStatus,
        this.reportingTo,
    });

    ApprovedBy copyWith({
        int? pk,
        Name? name,
        EmployeeId? employeeId,
        Email? email,
        Department? department,
        Position? position,
        DateTime? registeredDate,
        dynamic profilePic,
        CreatedByStatus? status,
        bool? blockedStatus,
        CreatedBy? reportingTo,
    }) => 
        ApprovedBy(
            pk: pk ?? this.pk,
            name: name ?? this.name,
            employeeId: employeeId ?? this.employeeId,
            email: email ?? this.email,
            department: department ?? this.department,
            position: position ?? this.position,
            registeredDate: registeredDate ?? this.registeredDate,
            profilePic: profilePic ?? this.profilePic,
            status: status ?? this.status,
            blockedStatus: blockedStatus ?? this.blockedStatus,
            reportingTo: reportingTo ?? this.reportingTo,
        );
}

class Department {
    int? id;
    String? departmentName;
    int? hrid;

    Department({
        this.id,
        this.departmentName,
        this.hrid,
    });

    Department copyWith({
        int? id,
        String? departmentName,
        int? hrid,
    }) => 
        Department(
            id: id ?? this.id,
            departmentName: departmentName ?? this.departmentName,
            hrid: hrid ?? this.hrid,
        );
}

class Position {
    int? id;
    String? position;
    int? did;
    int? hrid;

    Position({
        this.id,
        this.position,
        this.did,
        this.hrid,
    });

    Position copyWith({
        int? id,
        String? position,
        int? did,
        int? hrid,
    }) => 
        Position(
            id: id ?? this.id,
            position: position ?? this.position,
            did: did ?? this.did,
            hrid: hrid ?? this.hrid,
        );
}

class Count {
    int? completedTasks;
    int? completedOnTime;
    int? completedAfterTime;
    int? pendingTasks;
    int? overDue;

    Count({
        this.completedTasks,
        this.completedOnTime,
        this.completedAfterTime,
        this.pendingTasks,
        this.overDue,
    });

    Count copyWith({
        int? completedTasks,
        int? completedOnTime,
        int? completedAfterTime,
        int? pendingTasks,
        int? overDue,
    }) => 
        Count(
            completedTasks: completedTasks ?? this.completedTasks,
            completedOnTime: completedOnTime ?? this.completedOnTime,
            completedAfterTime: completedAfterTime ?? this.completedAfterTime,
            pendingTasks: pendingTasks ?? this.pendingTasks,
            overDue: overDue ?? this.overDue,
        );
}
