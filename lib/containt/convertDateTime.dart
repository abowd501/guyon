String timeAgo(DateTime dateTime){
  final difference=DateTime.now().difference(dateTime);
  if(difference.inDays>365){
    return '${(difference.inDays/365).floor()} سنة ';
  } else if(difference.inDays>30){
    return '${(difference.inDays/30).floor()} شهر ';
  }else if(difference.inDays>7){
    return '${(difference.inDays/7).floor()} شهر ';
  }else if(difference.inDays>0){
    return '${difference.inDays} يوم ';
  }else if(difference.inHours>0){
    return '${difference.inHours}منذ ساعة ';
  }else if(difference.inMinutes>0){
    return '${difference.inMinutes}منذ دقيقة ';
  }else{
    return 'الان';
  }
}