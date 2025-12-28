var socdata =
    '''24-46,124420-259708,584447-720297,51051-105889,6868562486-6868811237,55-116,895924-1049139,307156-347325,372342678-372437056,1791-5048,3172595555-3172666604,866800081-866923262,5446793-5524858,6077-10442,419-818,57540345-57638189,2143479-2274980,683602048-683810921,966-1697,56537997-56591017,1084127-1135835,1-14,2318887654-2318959425,1919154462-1919225485,351261-558210,769193-807148,4355566991-4355749498,809094-894510,11116-39985,9898980197-9898998927,99828221-99856128,9706624-9874989,119-335''';

var data = '''11-22,95-115,998-1012,1188511880-1188511890,222220-222224,
1698522-1698528,446443-446449,38593856-38593862,565653-565659,
824824821-824824827,2121212118-2121212124
''';

int calculate() {
  data = socdata;
  var runningTotal = 0;
  List<String> ranges = data.split(',');
  for (var range in ranges) {
    var bounds = range.split('-');
    var start = int.parse(bounds[0]);
    var end = int.parse(bounds[1]);

    for (var i = start; i <= end; i++) {
      bool counted = false;
      var len = i.toString().length;
      if (len % 2 == 0 && !counted) {
        var half = len ~/ 2;

        var firstHalf = i.toString().substring(0, half);
        var secondHalf = i.toString().substring(half);
        if (firstHalf == secondHalf) {
          print(i);
          runningTotal += i;
          counted = true;
        }
      }
      if (len % 3 == 0 && !counted) {
        var third = len ~/ 3;
        List<String> nums = [];
        nums.add(i.toString().substring(0, third));
        nums.add(i.toString().substring(third, third * 2));
        nums.add(i.toString().substring(third * 2, third * 3));
        if (nums[0] == nums[1] && nums[1] == nums[2]) {
          print(i);
          runningTotal += i;
          counted = true;
        }
      }
      if (len % 5 == 0 && !counted) {
        var fifth = len ~/ 5;
        List<String> nums = [];
        nums.add(i.toString().substring(0, fifth));
        nums.add(i.toString().substring(fifth, fifth * 2));
        nums.add(i.toString().substring(fifth * 2, fifth * 3));
        nums.add(i.toString().substring(fifth * 3, fifth * 4));
        nums.add(i.toString().substring(fifth * 4, fifth * 5));
        if (nums[0] == nums[1] &&
            nums[1] == nums[2] &&
            nums[2] == nums[3] &&
            nums[3] == nums[4]) {
          print(i);
          runningTotal += i;
          counted = true;
        }
      }
      if (len % 7 == 0 && !counted) {
        var seventh = len ~/ 7;
        List<String> nums = [];
        nums.add(i.toString().substring(0, seventh));
        nums.add(i.toString().substring(seventh, seventh * 2));
        nums.add(i.toString().substring(seventh * 2, seventh * 3));
        nums.add(i.toString().substring(seventh * 3, seventh * 4));
        nums.add(i.toString().substring(seventh * 4, seventh * 5));
        nums.add(i.toString().substring(seventh * 5, seventh * 6));
        nums.add(i.toString().substring(seventh * 6, seventh * 7));
        if (nums[0] == nums[1] &&
            nums[1] == nums[2] &&
            nums[2] == nums[3] &&
            nums[3] == nums[4] &&
            nums[4] == nums[5] &&
            nums[5] == nums[6]) {
          print(i);
          runningTotal += i;
          counted = true;
        }
      }
    }
  }
  return runningTotal;
}
