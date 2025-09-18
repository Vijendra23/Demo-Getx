
import 'dart:convert';

VendorListResponse vendorListResponseFromJson(String str) => VendorListResponse.fromJson(json.decode(str));

String vendorListResponseToJson(VendorListResponse data) => json.encode(data.toJson());

class VendorListResponse {
  VendorListResponse({
    required this.vendors,
  });

  List<Vendor>? vendors;

  factory VendorListResponse.fromJson(Map<String, dynamic> json) => VendorListResponse(
    vendors: json["vendors"] == null ? null : List<Vendor>.from(json["vendors"].map((x) => Vendor.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "vendors": vendors == null ? null : List<dynamic>.from(vendors!.map((x) => x.toJson())),
  };
}

class Vendor {
  Vendor({
    required this.name,
    required this.id,
  });

  String name;
  String id;

  factory Vendor.fromJson(Map<String, dynamic> json) => Vendor(
    name: json["name"] == null ? null : json["name"],
    id: json["id"] == null ? null : json["id"],
  );

  Map<String, dynamic> toJson() => {
    "name": name == null ? null : name,
    "id": id == null ? null : id,
  };
}
