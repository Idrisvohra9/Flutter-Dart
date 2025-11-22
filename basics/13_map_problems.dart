// 13_map_problems.dart
// Map manipulation problems with solutions

void main() {
  print('=== MAP PROBLEMS & SOLUTIONS ===\n');
  
  // Problem 1: Word Frequency Counter
  print('🎯 Problem 1: Word Frequency Counter');
  List<String> words = ['apple', 'banana', 'apple', 'orange', 'banana', 'apple'];
  Map<String, int> frequency = {};
  
  for (String word in words) {
    frequency[word] = (frequency[word] ?? 0) + 1;
  }
  
  print('Words: $words');
  print('Frequency: $frequency');
  
  // Find most frequent word
  String mostFrequent = '';
  int maxCount = 0;
  frequency.forEach((word, count) {
    if (count > maxCount) {
      maxCount = count;
      mostFrequent = word;
    }
  });
  print('Most frequent: "$mostFrequent" ($maxCount times)');
  
  // Problem 2: Group Students by Grade
  print('\n🎯 Problem 2: Group Students by Grade');
  Map<String, int> studentGrades = {
    'Alice': 95,
    'Bob': 87,
    'Charlie': 95,
    'Diana': 92,
    'Eve': 87,
    'Frank': 78
  };
  
  Map<int, List<String>> gradeGroups = {};
  studentGrades.forEach((name, grade) {
    gradeGroups.putIfAbsent(grade, () => []).add(name);
  });
  
  print('Student grades: $studentGrades');
  print('Groups by grade:');
  gradeGroups.forEach((grade, students) {
    print('  Grade $grade: $students');
  });
  
  // Problem 3: Inventory Management
  print('\n🎯 Problem 3: Inventory Management');
  Map<String, Map<String, dynamic>> inventory = {
    'laptop': {'quantity': 50, 'price': 999.99, 'category': 'Electronics'},
    'mouse': {'quantity': 200, 'price': 29.99, 'category': 'Electronics'},
    'book': {'quantity': 100, 'price': 15.99, 'category': 'Education'},
    'pen': {'quantity': 500, 'price': 1.99, 'category': 'Stationery'}
  };
  
  print('Inventory:');
  inventory.forEach((item, details) {
    print('  $item: ${details['quantity']} units at \$${details['price']}');
  });
  
  // Calculate total value
  double totalValue = 0;
  inventory.forEach((item, details) {
    totalValue += (details['quantity'] as int) * (details['price'] as double);
  });
  print('Total inventory value: \$${totalValue.toStringAsFixed(2)}');
  
  // Group by category
  Map<String, List<String>> categories = {};
  inventory.forEach((item, details) {
    String category = details['category'];
    categories.putIfAbsent(category, () => []).add(item);
  });
  print('Categories: $categories');
  
  // Problem 4: Merge Maps
  print('\n🎯 Problem 4: Merge Maps with Conflict Resolution');
  Map<String, int> scores1 = {'Alice': 85, 'Bob': 92, 'Charlie': 78};
  Map<String, int> scores2 = {'Bob': 88, 'Diana': 95, 'Alice': 90};
  
  print('Scores1: $scores1');
  print('Scores2: $scores2');
  
  // Simple merge (second overwrites first)
  Map<String, int> mergedOverwrite = {...scores1, ...scores2};
  print('Merged (overwrite): $mergedOverwrite');
  
  // Merge with sum
  Map<String, int> mergedSum = Map.from(scores1);
  scores2.forEach((name, score) {
    mergedSum[name] = (mergedSum[name] ?? 0) + score;
  });
  print('Merged (sum): $mergedSum');
  
  // Merge with average
  Map<String, double> mergedAvg = {};
  Map<String, int> counts = {};
  
  [scores1, scores2].forEach((map) {
    map.forEach((name, score) {
      mergedAvg[name] = ((mergedAvg[name] ?? 0) * (counts[name] ?? 0) + score) / ((counts[name] ?? 0) + 1);
      counts[name] = (counts[name] ?? 0) + 1;
    });
  });
  print('Merged (average): $mergedAvg');
  
  // Problem 5: Cache Implementation
  print('\n🎯 Problem 5: Simple LRU Cache');
  
  class SimpleCache {
    final int maxSize;
    final Map<String, String> _cache = {};
    final List<String> _accessOrder = [];
    
    SimpleCache(this.maxSize);
    
    String? get(String key) {
      if (_cache.containsKey(key)) {
        // Move to end (most recently used)
        _accessOrder.remove(key);
        _accessOrder.add(key);
        return _cache[key];
      }
      return null;
    }
    
    void put(String key, String value) {
      if (_cache.containsKey(key)) {
        _cache[key] = value;
        _accessOrder.remove(key);
        _accessOrder.add(key);
      } else {
        if (_cache.length >= maxSize) {
          // Remove least recently used
          String oldest = _accessOrder.removeAt(0);
          _cache.remove(oldest);
        }
        _cache[key] = value;
        _accessOrder.add(key);
      }
    }
    
    @override
    String toString() => 'Cache: $_cache, Order: $_accessOrder';
  }
  
  SimpleCache cache = SimpleCache(3);
  print('Cache max size: 3');
  
  cache.put('a', 'Apple');
  cache.put('b', 'Banana');
  cache.put('c', 'Cherry');
  print('After adding 3 items: $cache');
  
  cache.get('a'); // Access 'a' to make it most recent
  print('After accessing "a": $cache');
  
  cache.put('d', 'Date'); // Should evict 'b' (least recent)
  print('After adding "d": $cache');
  
  // Problem 6: Phone Book with Search
  print('\n🎯 Problem 6: Phone Book Operations');
  Map<String, Map<String, String>> phoneBook = {
    'Alice Johnson': {'phone': '555-0123', 'email': 'alice@email.com', 'city': 'New York'},
    'Bob Smith': {'phone': '555-0456', 'email': 'bob@email.com', 'city': 'Los Angeles'},
    'Charlie Brown': {'phone': '555-0789', 'email': 'charlie@email.com', 'city': 'Chicago'},
    'Diana Wilson': {'phone': '555-0321', 'email': 'diana@email.com', 'city': 'New York'}
  };
  
  print('Phone Book:');
  phoneBook.forEach((name, info) {
    print('  $name: ${info['phone']} (${info['city']})');
  });
  
  // Search by city
  String searchCity = 'New York';
  List<String> inCity = phoneBook.entries
      .where((entry) => entry.value['city'] == searchCity)
      .map((entry) => entry.key)
      .toList();
  print('People in $searchCity: $inCity');
  
  // Search by phone number
  String searchPhone = '555-0456';
  String? foundPerson = phoneBook.entries
      .where((entry) => entry.value['phone'] == searchPhone)
      .map((entry) => entry.key)
      .firstOrNull;
  print('Owner of $searchPhone: ${foundPerson ?? "Not found"}');
  
  // Group by city
  Map<String, List<String>> peopleByCity = {};
  phoneBook.forEach((name, info) {
    String city = info['city']!;
    peopleByCity.putIfAbsent(city, () => []).add(name);
  });
  print('Grouped by city: $peopleByCity');
  
  // Problem 7: Convert Between Data Formats
  print('\n🎯 Problem 7: Data Format Conversions');
  
  // Convert list of maps to map of lists
  List<Map<String, dynamic>> studentRecords = [
    {'name': 'Alice', 'math': 95, 'science': 88},
    {'name': 'Bob', 'math': 87, 'science': 92},
    {'name': 'Charlie', 'math': 92, 'science': 85}
  ];
  
  print('Student records: $studentRecords');
  
  // Convert to subject-wise scores
  Map<String, List<int>> subjectScores = {};
  for (Map<String, dynamic> record in studentRecords) {
    record.forEach((key, value) {
      if (key != 'name') {
        subjectScores.putIfAbsent(key, () => []).add(value as int);
      }
    });
  }
  print('Subject-wise scores: $subjectScores');
  
  // Calculate averages
  Map<String, double> subjectAverages = subjectScores.map((subject, scores) {
    double average = scores.reduce((a, b) => a + b) / scores.length;
    return MapEntry(subject, average);
  });
  print('Subject averages: $subjectAverages');
  
  // Problem 8: Configuration Management
  print('\n🎯 Problem 8: Configuration Management');
  Map<String, dynamic> defaultConfig = {
    'server': {'host': 'localhost', 'port': 8080, 'ssl': false},
    'database': {'url': 'localhost:5432', 'name': 'myapp', 'pool': 10},
    'logging': {'level': 'info', 'file': 'app.log'}
  };
  
  Map<String, dynamic> userConfig = {
    'server': {'port': 3000, 'ssl': true},
    'database': {'pool': 20},
    'cache': {'enabled': true, 'ttl': 3600}
  };
  
  print('Default config: $defaultConfig');
  print('User config: $userConfig');
  
  // Deep merge configurations
  Map<String, dynamic> mergeConfig(Map<String, dynamic> base, Map<String, dynamic> override) {
    Map<String, dynamic> result = Map.from(base);
    
    override.forEach((key, value) {
      if (value is Map<String, dynamic> && result[key] is Map<String, dynamic>) {
        result[key] = mergeConfig(result[key], value);
      } else {
        result[key] = value;
      }
    });
    
    return result;
  }
  
  Map<String, dynamic> finalConfig = mergeConfig(defaultConfig, userConfig);
  print('Merged config: $finalConfig');
  
  // Problem 9: Statistical Analysis
  print('\n🎯 Problem 9: Statistical Analysis of Map Data');
  Map<String, List<int>> testScores = {
    'Math': [85, 92, 78, 96, 88, 91],
    'Science': [89, 94, 82, 87, 93, 90],
    'English': [92, 88, 95, 89, 86, 94],
    'History': [87, 91, 84, 89, 92, 88]
  };
  
  print('Test scores by subject:');
  testScores.forEach((subject, scores) {
    print('  $subject: $scores');
  });
  
  // Calculate statistics for each subject
  Map<String, Map<String, double>> statistics = {};
  
  testScores.forEach((subject, scores) {
    double average = scores.reduce((a, b) => a + b) / scores.length;
    int max = scores.reduce((a, b) => a > b ? a : b);
    int min = scores.reduce((a, b) => a < b ? a : b);
    double range = (max - min).toDouble();
    
    statistics[subject] = {
      'average': average,
      'max': max.toDouble(),
      'min': min.toDouble(),
      'range': range,
    };
  });
  
  print('\nStatistics by subject:');
  statistics.forEach((subject, stats) {
    print('  $subject:');
    stats.forEach((stat, value) {
      print('    $stat: ${value.toStringAsFixed(2)}');
    });
  });
  
  // Problem 10: Graph Representation
  print('\n🎯 Problem 10: Graph as Adjacency Map');
  Map<String, List<String>> graph = {
    'A': ['B', 'C'],
    'B': ['A', 'D', 'E'],
    'C': ['A', 'F'],
    'D': ['B'],
    'E': ['B', 'F'],
    'F': ['C', 'E']
  };
  
  print('Graph (adjacency list): $graph');
  
  // Find all paths from one node to another (simple DFS)
  List<List<String>> findPaths(String start, String end, Map<String, List<String>> graph) {
    List<List<String>> paths = [];
    
    void dfs(String current, String target, List<String> path, Set<String> visited) {
      if (current == target) {
        paths.add([...path, current]);
        return;
      }
      
      if (visited.contains(current)) return;
      visited.add(current);
      
      List<String> neighbors = graph[current] ?? [];
      for (String neighbor in neighbors) {
        dfs(neighbor, target, [...path, current], Set.from(visited));
      }
    }
    
    dfs(start, end, [], {});
    return paths;
  }
  
  List<List<String>> paths = findPaths('A', 'F', graph);
  print('Paths from A to F: $paths');
  
  // Count connections (degree of each node)
  Map<String, int> degrees = {};
  graph.forEach((node, neighbors) {
    degrees[node] = neighbors.length;
  });
  print('Node degrees: $degrees');
  
  print('\n🎉 All map problems completed!');
}

/*
SUMMARY OF MAP PROBLEMS:

1. Word Frequency - Basic counting with maps
2. Group by Grade - Grouping data using maps
3. Inventory Management - Nested maps and calculations
4. Merge Maps - Different merge strategies
5. LRU Cache - Using maps with ordered access
6. Phone Book - Search and filtering operations
7. Data Format Conversion - Between different structures
8. Configuration Management - Deep merging of configs
9. Statistical Analysis - Computing stats from map data
10. Graph Representation - Adjacency list and path finding

KEY CONCEPTS COVERED:
- Map creation and initialization
- Nested maps and complex data structures
- Grouping and aggregation operations
- Map merging and conflict resolution
- Search and filtering in maps
- Data structure conversions
- Statistical calculations
- Graph algorithms with maps
- Cache implementation patterns
- Configuration management patterns
*/