class SignupRequestModel {
  String ? userId;
   String? firstName;
   String? lastName;
   String? email;
   String? password;
   String? phone;
   String? gender;
   int? genderId;
   String? dateOfBirth;
  SignupRequestModel({
     this.userId,
     this.firstName,
     this.lastName,
     this.email,
     this.password,
     this.phone,
     this.gender,
     this.genderId,
     this.dateOfBirth,
  });

  Map<String, dynamic> toJson() {
    return {
      "UserId": userId,
      "FirstName": firstName,
      "LastName": lastName,
      "GenderId": genderId,
      "Gender": gender,
      "DateOfBirth": dateOfBirth,
      "Email": email,
      "Password": password,
      "Phone": phone,
    };
  }
}