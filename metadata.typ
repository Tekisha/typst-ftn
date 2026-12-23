#let format_strane = "iso-b5"         // могуће вредности: iso-b5, a4
#let naslov = [Језик за декларативно форматирање апстрактног синтаксног стабла у _Parglare_-у]
#let autor = "Теодор Видаковић"

// На енглеском
#let naslov_eng = "A Language for Declarative Abstract Syntax Tree Formatting in Parglare"
#let autor_eng = "Teodor Vidakovic"

#let indeks = "R2 13/2025"

// Име и презиме ментора
#let mentor = "Игор Дејановић"
// Звање: редовни професор, ванредни професор, доцент
#let mentor_zvanje = "редовни професор"

// Скинути коментаре са одговарајућих линија
#let studijski_program = "Софтверско инжењерство и информационе технологије"
//#let studijski_program = "Рачунарство и аутоматика"
#let stepen = "Мастер академске студије"
//#let stepen = "Основне академске студије"

#let godina = [#datetime.today().year()]

#let kljucne_reci = "форматирање кода, pretty printing, апстрактно синтаксно стабло, алгебра докумената, језик специфичан за домен, Parglare"
#let apstrakt = [
     У раду је размотрен проблем претварања апстрактног синтаксног стабла (AST) у текст, познат као _pretty_ _printing_. Правила форматирања се често пишу ручно као обилазак стабла, па се мешају са логиком програма. Предложен је језик специфичан за домен којим се та правила задају декларативно, на основу алгебре документа. Правила се бирају по класи чвора и по контексту, па исти чвор може имати различит изглед у различитим окружењима.
]

// На енглеском
#let kljucne_reci_eng = "code formatting, pretty printing, abstract syntax tree, document algebra, domain-specific language, Parglare"
#let apstrakt_eng = [
     This thesis addresses the problem of converting an abstract syntax tree (AST) into text, known as pretty printing. Formatting rules are often written by hand as a tree traversal, so they are mixed with the program logic. A domain-specific language is proposed in which these rules are specified declaratively, based on document algebra. Rules are selected by node class and, where needed, by context, so the same node can look different in different environments.
]

// TODO: Текст задатка добијате од ментора. Заменити доле #lorem(100) са текстом задатка.
#let zadatak = [
     #lorem(100)
]

// TODO: Датум одбране и чланове комисије добијате од ментора
#let datum_odbrane = "01.01.2025"
#let komisija_predsednik = "Петар Петровић"
#let komisija_predsednik_zvanje = "ванредни професор"
#let komisija_clan = "Марко Марковић"
#let komisija_clan_zvanje = "доцент"

// На енглеском уписати чланове на латиници
#let komisija_predsednik_eng = "Petar Petrović"
#let komisija_clan_eng = "Marko Marković"
#let mentor_eng = "Igor Dejanović"


// Ово даље углавном не треба мењати.

#let zvanje_eng = (
     "редовни професор": "full professor",
     "ванредни професор": "assoc. professor",
     "доцент": "assist. professor",
)
#let komisija_predsednik_zvanje_eng = zvanje_eng.at(komisija_predsednik_zvanje)
#let komisija_clan_zvanje_eng = zvanje_eng.at(komisija_clan_zvanje)
#let mentor_zvanje_eng = zvanje_eng.at(mentor_zvanje)


#let vrsta_rada = if stepen == "Мастер академске студије" {
    "Дипломски - мастер рад"
} else {
    "Дипломски - бечелор рад"
}

#let oblast = "Електротехничко и рачунарско инжењерство"
#let oblast_eng = "Electrical and Computer Engineering"
#let disciplina = "Примењене рачунарске науке и информатика"
#let disciplina_eng = "Applied computer science and informatics"

#import "funkcije.typ": *
// Поглавља/страна/цитата/табела/слика/графика/прилога
#let fizicki_opis = physical()
