class UserModel {
  String? uid;
  String? name;
  String? email;
  String? phone;
  String? age;
  String? gender;
  String? address;
  String? bio;
  List<String>? hobbies;

  UserModel(
      {this.uid,
      this.name,
      this.email,
      this.phone,
      this.age,
      this.gender,
      this.address,
      this.bio,
      this.hobbies});

  UserModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    age = json['age'];
    gender = json['gender'];
    address = json['address'];
    bio = json['bio'];
    hobbies = json['hobbies'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uid'] = uid;
    data['name'] = name;
    data['email'] = email;
    data['phone'] = phone;
    data['age'] = age;
    data['gender'] = gender;
    data['address'] = address;
    data['bio'] = bio;
    data['hobbies'] = hobbies;
    return data;
  }
}