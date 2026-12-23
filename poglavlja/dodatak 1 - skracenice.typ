// Овде пишете скраћенице које сте користили у тексту
 
#import "../funkcije.typ": dodatak

// Због аутоматског бројања сваки додатак мора имати лабелу са префиксом
// dodatak- као у наслову испод.
= Списак коришћених скраћеница <dodatak-1>

#dodatak(
    table(
        table.header[*Скраћеница*][*Опис*],

        [AST], [_Abstract Syntax Tree_ – апстрактно синтаксно стабло],
        [CFG], [_Context-Free Grammar_ – контекстно слободна граматика],
        [DSL], [_Domain-Specific Language_ – језик специфичан за домен],
        [GLR], [_Generalized LR_ – уопштени LR алгоритам парсирања, који може да обради и вишезначне граматике],
        [GPP], [_Generic Pretty-Printer_ – генерички алат за исписивање (_pretty printing_)],
        [LALR], [_Look-Ahead LR_ – варијанта LR парсирања са једним симболом унапред и мањим табелама],
        [LL], [_Left-to-right, Leftmost derivation_ – парсирање слева надесно, са најлевљим извођењем],
        [LR], [_Left-to-right, Rightmost derivation_ – парсирање слева надесно, са најдешњим извођењем у обрнутом редоследу],
        [SQL], [_Structured Query Language_ – језик за рад са релационим базама података],
        [VSC], [_Visual Studio Code_ – едитор кода],
    ),
)
