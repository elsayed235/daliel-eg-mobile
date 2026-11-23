class SetSubscribeCategoryParams {
  int? catId ;
  int? subCatId ;

  SetSubscribeCategoryParams({this.catId,this.subCatId});

  Map<String, dynamic> toJson ()=> {
   if (catId != null) "categoryId": catId,
   if (subCatId != null) "subCategoryId": subCatId
  };
}