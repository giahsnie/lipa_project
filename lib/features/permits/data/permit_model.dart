class PermitRequest {
  String classification; // Step 1: Residential, Commercial, etc.
  String fullName;       // Step 2
  String nationalId;     // Step 2
  String email;          // Step 2
  String purpose;        // Step 2
  String locationAddress; // Step 3

  PermitRequest({
    this.classification = '',
    this.fullName = '',
    this.nationalId = '',
    this.email = '',
    this.purpose = '',
    this.locationAddress = '',
  });
}