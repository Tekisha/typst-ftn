= Примери употребе

Ово поглавље показује како се систем користи на три примера. Први је JSON, други је језик за аритметичке изразе, а трећи је подскуп језика C. Примери се разликују по извору AST-а и по врсти правила која су потребна. Сваки пример приказује правила форматирања и добијени резултат.

== JSON пример

Језик JSON је описан сопственом граматиком у _Parglare_-у. Вредност је стринг, број, логичка вредност, `null`, објекат или низ. Објекат и низ садрже листе раздвојене зарезом, записане као `JsonMember*[Comma]` и `JsonValue*[Comma]`. AST чине класе `JsonObject`, `JsonMember`, `JsonArray`, `JsonString`, `JsonNumber`, `JsonBool` и `JsonNull`.

Правила форматирања приказана су на листингу @lst:json-rules. Правила `JsonObject` и `JsonArray` не задају сепаратор у `list`. Зарез се чита из граматике, па правило остаје кратко.

#figure(
  align(left, ```text
  rule JsonObject =
      text("{") ++
      nest(2, softline() ++ list(node.members, item)) ++
      softline() ++
      text("}");

  rule JsonArray =
      group(
          text("[") ++
          nest(2, softline() ++ list(node.values, item)) ++
          softline() ++
          text("]")
      );

  rule JsonMember =
      format(node.key) ++ text(": ") ++ format(node.value);

  rule JsonString =
      text("\"") ++ escaped(node.value) ++ text("\"");

  rule JsonBool = lower(node.value);
  ```),
  kind: raw,
  supplement: [Листинг],
  caption: [Правила форматирања за _JSON_],
) <lst:json-rules>

Објекат није у групи, па се сваки члан исписује у новом реду. Низ је у групи, па се исписује у једној линији ако стане у задату ширину. За улаз `{"x": true, "y": [2, 3]}` и ширину 80 добија се излаз са листинга @lst:json-wide. За ширину 5 низ се прелама, као на листингу @lst:json-narrow.

#figure(
  align(left, ```text
  {
    "x": true,
    "y": [ 2.0, 3.0 ]
  }
  ```),
  kind: raw,
  supplement: [Листинг],
  caption: [Излаз за ширину 80],
) <lst:json-wide>

#figure(
  align(left, ```text
  {
    "x": true,
    "y": [
      2.0,
      3.0
    ]
  }
  ```),
  kind: raw,
  supplement: [Листинг],
  caption: [Излаз за ширину 5],
) <lst:json-narrow>

Правило `JsonString` користи `escaped`, па се знакови навода и обрнуте косе црте исправно означавају. Правило `JsonBool` користи `lower`, јер AST чува вредност `True` или `False`. Број се чува као `float`, па се `2` исписује као `2.0`. То је ограничење примера, а не језика за правила.

== Калкулатор пример

Други пример је језик за аритметичке изразе са: операторима `+`, `-`, `*` и `/`, заградама, стринговима и коментарима. Коментари су део AST-а. Коментар може да заузима своју линију (`CommentLine`) или да стоји иза израза (`ExprLine`). Тако се коментари не губе при форматирању, за разлику од примера са језиком C.

Правила форматирања приказана су на листингу @lst:calc-rules. Бинарна операција је у групи. Због тога се оператор и десни операнд преламају тек када израз не стаје у линију.

#figure(
  align(left, ```text
  rule Calc = list(node.lines, item, line()) ++ line();

  rule ExprLine =
      format(node.expr) ++
      optional(node.comment, "  " ++ node.comment);

  rule BinaryOp =
      group(
          format(node.left) ++ " " ++ node.op ++
          softline() ++ format(node.right)
      );

  rule Paren = "(" ++ format(node.expr) ++ ")";
  ```),
  kind: raw,
  supplement: [Листинг],
  caption: [Изводи из правила форматирања за калкулатор],
) <lst:calc-rules>

За улаз `1 + 2 * 3` и `10 - 5` излаз при ширини 80 је непромењен. При ширини 5 добија прелом. Излаз је приказан на листингу @lst:calc-narrow.

#figure(
  align(left, ```text
  1 +
  2 * 3

  10 -
  5
  ```),
  kind: raw,
  supplement: [Листинг],
  caption: [Излаз за ширину 5],
) <lst:calc-narrow>

Конструкт `optional` додаје коментар иза израза само када постоји, а заграде се чувају правилом `Paren`.

== Језик C пример

Трећи пример форматира подскуп језика C. AST не гради _Parglare_, већ библиотека _pycparser_. Систем зато ради над стаблом које не познаје, а правила се везују за имена класа чворова (`FileAST`, `FuncDef`, `If`, `BinaryOp` и друге).

Овaј пример користи контексте. Исти чвор се исписује различито у зависности од места: 
- као наредба (`statement`), као израз без спољашњих заграда (`bare`);
- као тело гране (`branch`); 
- као тело иза `else` (`else_branch`). 

Изводи из правила приказани су на листингу @lst:c-rules.

#figure(
  align(left, ```text
  rule Compound in branch = " " ++ format(node);

  rule default in branch =
      nest(4, line() ++ format(node, statement));

  rule If =
      "if (" ++ format(node.cond, bare) ++ ")" ++
      format(node.iftrue, branch) ++
      optional(node.iffalse,
          format(node.iftrue, before_else) ++
          format(node.iffalse, else_branch));

  rule BinaryOp =
      group("(" ++ format(node.left) ++ " " ++ node.op ++
            nest(4, softline() ++ format(node.right)) ++ ")");
  ```),
  kind: raw,
  supplement: [Листинг],
  caption: [Дио правила форматирања за језик C],
) <lst:c-rules>

Резултат форматирања функције `factorial` приказан је на листингу @lst:c-io. Улаз је написан без размака и преломa. Излаз има једнообразно увлачење од четири размака.

#figure(
  grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align(left, ```c
    int factorial(int n){
    int result=1;
    int i;
    for(i=2;i<=n;i++){result=result*i;}
    return result;}
    ```),
    align(left, ```c
    int factorial(int n) {
        int result = 1;
        int i;
        for (i = 2; i <= n; i++) {
            result = (result * i);
        }
        return result;
    }
    ```),
  ),
  kind: raw,
  supplement: [Листинг],
  caption: [Улаз (лево) и излаз (десно) за функцију `factorial`],
) <lst:c-io>

Излаз садржи заграде око `result * i`. Правила за `BinaryOp` увек исписују заграде. Тако излаз задржава структуру стабла. Недостатак су сувишне заграде.

== Интеграција са едитором

Командна линија омогућава да се форматер повеже са едитором кода. У _Visual Studio Code_-у (VSC) то значи да се датотека форматира сваким чувањем, без ручног покретања. Подешавање је тестирано на примеру језика C.

VSC нема форматер за произвољан језик. Зато се користи проширење које позива спољашњу наредбу. Проширење шаље садржај документа наредби преко стандардног улаза и замењује документ стандардним излазом. Подешавање је приказано на листингу @lst:vscode.

#figure(
  align(left, ```json
  "externalFormatters.globPatterns": {
      "**/*.c": {
          "command": "/putanja/do/python",
          "arguments": [
              "-m", "parglare_formatter", "-",
              "--parser", "paket.modul:parse_c",
              "--rules", "/putanja/do/formatting_rules.dsl"
          ]
      }
  },
  "[c]": {
      "editor.formatOnSave": true,
      "editor.defaultFormatter": "SteefH.external-formatters"
  }
  ```),
  kind: raw,
  supplement: [Листинг],
  caption: [Подешавање форматирања при чувању у VSC-у],
) <lst:vscode>

Проширење не разрешава променљиве као што је `${workspaceFolder}`, па се у подешавању користе апсолутне путање. Подешавање `editor.formatOnSave` укључује форматирање при чувању, а `editor.defaultFormatter` бира проширење које га обавља.

Интеграција има ограничења. Сваки језик захтева сопствени унос са својом функцијом парсирања и правилима.

Ефекат је приказан на слици @fig:vscode-before-after. Горе је датотека пре чувања, а доле иста датотека након чувања.

#figure(
  stack(
    dir: ttb,
    spacing: 1em,
    figure(
      image("../slike/vscode-pre.png", width: 90%),
      caption: [Пре чувања],
      supplement: none,
      numbering: none,
    ),
    figure(
      image("../slike/vscode-posle.png", width: 90%),
      caption: [После чувања],
      supplement: none,
      numbering: none,
    ),
  ),
  caption: [Датотека у VSC-у пре и после чувања],
) <fig:vscode-before-after>

== Провера исправности

За сва три примера тестови проверавају два својства: 

- Прво је очување стабла. AST добијен парсирањем форматираног излаза једнак је оригиналном.
- Друго својство је идемпотентност. То представља да поновно форматирање излаза даје исти текст.

Својства се проверавају за ширине 1, 5, 10, 40, 80 и 200. За _JSON_ се користи седам улаза, укључујући празан објекат, празан низ и угнежђене низове. Исти улази се форматирају и правилима са експлицитним сепаратором и правилима у којима се сепаратор чита из граматике. Додатни тест проверава да оба скупа правила дају исти излаз.

За калкулатор се тестира двадесет и четири улаза. Међу њима су: угнежђене заграде, изрази у више редова, стрингови који садрже `//`, празни редови и коментари на различитим местима. Посебан тест проверава да коментари остају у истом редоследу при свим ширинама. За језик C проверавају се мањи програми, делови програма и већи програм са свим конструктима из примера.

