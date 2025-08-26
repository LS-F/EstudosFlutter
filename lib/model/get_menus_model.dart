
class GetMenus {
  String codigoMenu;
  String descMenu;


  GetMenus({
    required this.codigoMenu,
    required this.descMenu,
  });

  factory GetMenus.fromJson(Map<String, dynamic> json) => GetMenus(
    codigoMenu: json['codigoMenu'], 
    descMenu: json['descMenu'], 

  );

}