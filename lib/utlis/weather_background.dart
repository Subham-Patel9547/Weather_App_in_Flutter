String getBackground(String condition) {
  condition = condition.toLowerCase();

  if (condition.contains("rain")) {
    return "assets/images/rainy.jpg";
  }

  if (condition.contains("cloud")) {
    return "assets/images/cloudy.jpg";
  }

  if (condition.contains("sun")) {
    return "assets/images/sunny.jpg";
  }

  return "assets/images/night.jpg";
}
