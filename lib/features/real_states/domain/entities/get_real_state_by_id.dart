class GetRealStateById {
  String realStateId ;
  String lang ;
  GetRealStateById({required this.realStateId, required this.lang});
  String toQueryParams ()=> "?realStateId=$realStateId&lang=$lang";
}