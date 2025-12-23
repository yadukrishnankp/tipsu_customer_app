class ColorFilterHelper{
  var none = [1.0 ,0.0 ,0.0 ,0.0, 0.0,
    0.0, 1.0 ,0.0 ,0.0 ,0.0,
    0.0, 0.0, 1.0, 0.0 ,0.0,
    0.0, 0.0, 0.0, 1.0, 0.0];

  var sepia = [0.39, 0.769, 0.189, 0.0,
    0.0, 0.349, 0.686, 0.168,
    0.0, 0.0, 0.272, 0.534, 0.131,
    0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0];

  var greyScale = [0.2126, 0.7152, 0.0722, 0.0, 0.0,
    0.2126, 0.7152, 0.0722, 0.0, 0.0,
    0.2126, 0.7152, 0.0722, 0.0, 0.0,
    0.0, 0.0, 0.0, 1.0, 0.0];

  var vintage = [0.9, 0.5, 0.1, 0.0, 0.0,
    0.3, 0.8, 0.1, 0.0, 0.0,
    0.2, 0.3, 0.5, 0.0, 0.0,
    0.0, 0.0, 0.0, 1.0, 0.0];

  var filter1 = [1.0, 0.0, 0.2, 0.0, 0.0,
    0.0, 1.0, 0.0, 0.0, 0.0,
    0.0, 0.0, 1.0, 0.0, 0.0,
    0.0, 0.0, 0.0, 1.0, 0.0];

  var filter2 = [0.4, 0.4, -0.3, 0.0, 0.0,
    0.0, 1.0, 0.0, 0.0, 0.0,
    0.0, 0.0, 1.2, 0.0, 0.0,
    -1.2, 0.6, 0.7, 1.0, 0.0];

  var filter3 = [0.8, 0.5, 0.0, 0.0, 0.0,
    0.0, 1.1,0.0, 0.0, 0.0,
    0.0, 0.2, 1.1 , 0.0, 0.0,
    0.0, 0.0, 0.0, 1.0, 0.0];

  var filter4 = [1.1, 0.0, 0.0, 0.0, 0.0,
    0.2, 1.0,-0.4, 0.0, 0.0,
    -0.1, 0.0, 1.0 , 0.0, 0.0,
    0.0, 0.0, 0.0, 1.0, 0.0];

  var filter5 = [1.2, 0.1, 0.5, 0.0, 0.0,
    0.1, 1.0,0.05, 0.0, 0.0,
    0.0, 0.1, 1.0 , 0.0, 0.0,
    0.0, 0.0, 0.0, 1.0, 0.0];

  List<List<double>> filterList=[];
  List filterListName=[];
  List<Map<String, List<double>>> filterListMap=[];

  loadFilterList(){
    filterList.add(none);
    filterListName.add('none');
    filterList.add(sepia);
    filterListName.add('sepia');
    filterList.add(greyScale);
    filterListName.add('greyScale');
    filterList.add(vintage);
    filterListName.add('vintage');
    filterList.add(filter1);
    filterListName.add('filter1');
    filterList.add(filter2);
    filterListName.add('filter2');
    filterList.add(filter3);
    filterListName.add('filter3');
    filterList.add(filter4);
    filterListName.add('filter4');
    filterList.add(filter5);
    filterListName.add('filter5');

  }

 List<Map<String,List<double>>> loadFilterMap(){
    if(filterList.length!=0){
      for(int i=0;i<filterList.length;i++){
        Map<String,List<double>> map={
          filterListName[i].toString():filterList[i]
        };
        filterListMap.add(map);
      }
    }
    return filterListMap;
  }
}