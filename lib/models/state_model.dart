class StateData {
  bool? status;
  String? message;
  List<State>? state;

  StateData({this.status, this.message, this.state});

  StateData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      state = <State>[];
      json['data'].forEach((v) {
        state!.add(State.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (state != null) {
      data['data'] = state!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class State {
  int? id;
  String? stateName;
  String? stateCode;
  int? stateNumber;

  State({this.id, this.stateName, this.stateCode, this.stateNumber});

  State.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    stateName = json['state_name'];
    stateCode = json['state_code'];
    stateNumber = json['state_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['state_name'] = stateName;
    data['state_code'] = stateCode;
    data['state_number'] = stateNumber;
    return data;
  }
}