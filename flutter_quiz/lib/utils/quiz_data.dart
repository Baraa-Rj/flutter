/// Quiz questions data
class QuizData {
  static final List<Map<String, Object>> questions = [
    {
      'question': 'Which widget type can change its state and rebuild the UI?',
      'options': ['StatelessWidget', 'StatefulWidget', 'Container', 'Text'],
      'answer': 'StatefulWidget',
    },
    {
      'question': 'What class is used to read text from a TextField?',
      'options': ['TextReader', 'TextController', 'TextEditingController', 'InputController'],
      'answer': 'TextEditingController',
    },
    {
      'question': 'What method must you call to update the UI in a StatefulWidget?',
      'options': ['update()', 'rebuild()', 'setState()', 'refresh()'],
      'answer': 'setState()',
    },
    {
      'question': 'What should you ALWAYS do with a TextEditingController when done?',
      'options': ['Clear it', 'Reset it', 'Dispose it', 'Delete it'],
      'answer': 'Dispose it',
    },
    {
      'question': 'What type should a DropdownButton value be initially?',
      'options': ['String', 'String?', 'Object', 'dynamic'],
      'answer': 'String?',
    },
    {
      'question': 'Which Navigator method allows you to go back to the previous screen?',
      'options': ['Navigator.push()', 'Navigator.pop()', 'Navigator.back()', 'Navigator.return()'],
      'answer': 'Navigator.pop()',
    },
    {
      'question': 'Which BoxDecoration property creates rounded corners?',
      'options': ['corners', 'borderRadius', 'rounded', 'edgeRadius'],
      'answer': 'borderRadius',
    },
    {
      'question': 'Which lifecycle method runs ONCE when a widget is created?',
      'options': ['build()', 'initState()', 'dispose()', 'createState()'],
      'answer': 'initState()',
    },
    {
      'question': 'Which lifecycle method runs ONCE when a widget is destroyed?',
      'options': ['build()', 'initState()', 'dispose()', 'destroyState()'],
      'answer': 'dispose()',
    },
    {
      'question': 'What property adds an icon to the left of a TextField?',
      'options': ['icon', 'leftIcon', 'prefixIcon', 'startIcon'],
      'answer': 'prefixIcon',
    },
    {
      'question': 'Which widget makes a column scrollable?',
      'options': ['ScrollView', 'ScrollableColumn', 'SingleChildScrollView', 'ListView'],
      'answer': 'SingleChildScrollView',
    },
    {
      'question': 'What does Navigator.pushReplacement() do?',
      'options': [
        'Pushes a new screen',
        'Replaces current screen (no back button)',
        'Refreshes current screen',
        'Replaces app theme',
      ],
      'answer': 'Replaces current screen (no back button)',
    },
    {
      'question': 'Which property of BoxDecoration creates a shadow?',
      'options': ['shadow', 'dropShadow', 'boxShadow', 'elevation'],
      'answer': 'boxShadow',
    },
    {
      'question': 'What operator expands a list into individual items?',
      'options': ['*', '...', '++', '<<'],
      'answer': '...',
    },
    {
      'question': 'How do you access widget properties in a State class?',
      'options': ['this.property', 'widget.property', 'super.property', 'parent.property'],
      'answer': 'widget.property',
    },
    {
      'question': 'What does the hintText property do in InputDecoration?',
      'options': [
        'Shows error message',
        'Shows placeholder text',
        'Shows validation text',
        'Shows tooltip',
      ],
      'answer': 'Shows placeholder text',
    },
    {
      'question': 'Which class creates a repeating timer?',
      'options': ['Timer.repeat()', 'Timer.periodic()', 'Timer.interval()', 'RepeatingTimer()'],
      'answer': 'Timer.periodic()',
    },
    {
      'question': 'What must you do to prevent memory leaks with Timers?',
      'options': ['Stop it', 'Cancel it in dispose()', 'Reset it', 'Nothing'],
      'answer': 'Cancel it in dispose()',
    },
    {
      'question': 'Which BoxDecoration property creates a gradient background?',
      'options': ['background', 'color', 'gradient', 'colors'],
      'answer': 'gradient',
    },
    {
      'question': 'What symbol makes a type nullable in Dart?',
      'options': ['!', '?', '*', '~'],
      'answer': '?',
    },
    {
      'question': 'What symbol asserts a nullable value is NOT null?',
      'options': ['!', '?', '*', '&'],
      'answer': '!',
    },
    {
      'question': 'Which property in InputDecoration adds a border?',
      'options': ['outline', 'border', 'boxBorder', 'inputBorder'],
      'answer': 'border',
    },
    {
      'question': 'What does EdgeInsets.all(16) do?',
      'options': [
        'Adds 16px padding on all sides',
        'Adds 16px margin',
        'Sets width to 16px',
        'Sets height to 16px',
      ],
      'answer': 'Adds 16px padding on all sides',
    },
    {
      'question': 'How do you pass data to a new screen with Navigator.push?',
      'options': [
        'Using global variables',
        'Using constructor parameters',
        'Using setState',
        'Using shared preferences',
      ],
      'answer': 'Using constructor parameters',
    },
    {
      'question': 'What property arranges children in a Column vertically?',
      'options': ['verticalAlignment', 'mainAxisAlignment', 'crossAxisAlignment', 'alignment'],
      'answer': 'mainAxisAlignment',
    },
    {
      'question': 'What widget creates empty space between widgets?',
      'options': ['Space', 'Gap', 'SizedBox', 'Spacer'],
      'answer': 'SizedBox',
    },
    {
      'question': 'Which widget shows a temporary message at the bottom of screen?',
      'options': ['Toast', 'SnackBar', 'Alert', 'Popup'],
      'answer': 'SnackBar',
    },
    {
      'question': 'What is the correct way to get text from a controller?',
      'options': ['controller.value', 'controller.text', 'controller.getText()', 'controller.input'],
      'answer': 'controller.text',
    },
    {
      'question': 'Which method converts a list to DropdownMenuItems?',
      'options': ['forEach', 'convert', 'map', 'transform'],
      'answer': 'map',
    },
    {
      'question': 'What parameter in BoxShadow controls shadow blur?',
      'options': ['blur', 'blurRadius', 'spread', 'radius'],
      'answer': 'blurRadius',
    },
    {
      'question': 'What does const keyword do in Flutter?',
      'options': [
        'Makes variable constant',
        'Creates compile-time constant (improves performance)',
        'Prevents changes',
        'Makes widget static',
      ],
      'answer': 'Creates compile-time constant (improves performance)',
    },
    {
      'question': 'Which widget provides structure with AppBar and Body?',
      'options': ['Container', 'Scaffold', 'MaterialApp', 'Page'],
      'answer': 'Scaffold',
    },
    {
      'question': 'What is the main axis in a Column?',
      'options': ['Horizontal', 'Vertical', 'Diagonal', 'Centered'],
      'answer': 'Vertical',
    },
    {
      'question': 'How do you embed variables in a string?',
      'options': ['+ operator', r'${variable}', 'concat()', 'variable + string'],
      'answer': r'${variable}',
    },
    {
      'question': 'What does the required keyword mean in parameters?',
      'options': [
        'Parameter is optional',
        'Parameter must be provided',
        'Parameter has default value',
        'Parameter is validated',
      ],
      'answer': 'Parameter must be provided',
    },
  ];
}
