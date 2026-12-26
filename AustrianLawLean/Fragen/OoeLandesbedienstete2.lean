import AustrianLawLean.OoeLVBG.Abfertigung
import AustrianLawLean.OoeLVBG.Auszahlung
import AustrianLawLean.OoeLVBG.Familienfreistellung
import AustrianLawLean.OoeLVBG.Ueberstunden

/-!
# Fragen: Vertragsbedienstete des Landes Oberösterreich (Auszahlung, Überstunden, Familie, Abfertigung)

Beispielfragen an die Module unter `OoeLVBG`. Die Antworten gelten im Modell, mit den genannten Annahmen und für das am
26. Dezember 2026 geltende Recht. Gemeint sind Vertragsbedienstete, die nicht Lehrpersonen sind. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeLandesbedienstete2

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.OoeLVBG.Auszahlung in
/-- **Frage:** Sie arbeiten als Vertragsbedienstete oder Vertragsbediensteter des Landes Oberösterreich, das Besoldungsgesetz 2001 gilt
für Sie nicht. Der 15. November 2026 ist ein Sonntag. Bekommen Sie das Gehalt erst am Montag?
**Antwort:** Nein, es kommt schon am Freitag, dem 13. November. Fällt der 15. auf einen arbeitsfreien Tag, wird am Arbeitstag davor
gezahlt, nie später. -/
theorem frage_auszahlung : auszahltagEntgelt false 2026 11 none = some ⟨2026, 11, 13⟩ := by decide +kernel

open AustrianLawLean.OoeLVBG.Auszahlung in
/-- **Frage:** Sie haben einen Anspruch schriftlich beim Land geltend gemacht. Er wird am 1. April 2026 endgültig abgelehnt. Reicht es,
wenn Sie im August klagen, damit die Verjährung unterbrochen bleibt?
**Antwort:** Nein, die Unterbrechung gilt dann als nicht eingetreten, denn Sie hatten nur drei Monate. Die Verjährung läuft also so, als
hätten Sie nie geltend gemacht. Ob der Anspruch dann schon verjährt ist, prüft das Modell nicht. Das gilt nur, wenn für Sie das
Besoldungsgesetz 2001 nicht anzuwenden ist. -/
theorem frage_klage_zu_spaet :
    unterbrechungBleibt false { muster with abschlaegig := some ⟨2026, 4, 1⟩, klage := some ⟨2026, 8, 3⟩ } ⟨2026, 9, 1⟩
      (argKalender .offen) = some .nein := by decide +kernel

open AustrianLawLean.OoeLVBG.Ueberstunden in
/-- **Frage:** Sie haben an einem Sonntag im März 2026 neun Stunden Überstunden geleistet und verlangen rechtzeitig Zeitausgleich, ohne
flexibles Arbeitszeitmodell. Sind das 18 Stunden Freizeit?
**Antwort:** Nein, es sind 19 Stunden: acht Stunden zählen doppelt (16 Stunden), die neunte Stunde dreifach (3 Stunden). Das gilt nicht für
Teilzeit unterhalb der vollen Wochendienstzeit. -/
theorem frage_sonntagsstunden : sonntagHalbeMinuten false 540 = 2 * (19 * 60) := by decide

open AustrianLawLean.OoeLVBG.Ueberstunden in
/-- **Frage:** Sie haben nicht angeordnet länger gearbeitet, um einen Schaden abzuwenden, niemand war erreichbar, und es war nicht Ihr
Versäumnis. Sie melden es erst nach zehn Tagen. Sind das Überstunden?
**Antwort:** Nein, die schriftliche Meldung muss binnen einer Woche erfolgen. Nur wenn ein unvorhergesehenes, unabwendbares Ereignis
Sie ohne Ihr Verschulden gehindert hat, verlängert sich die Woche um diese Zeit. -/
theorem frage_meldung_spaet :
    gleichgehalten { muster with meldung := some ⟨2026, 3, 12⟩ } (argKalender .offen) = some .nein := by decide +kernel

open AustrianLawLean.OoeLVBG.Ueberstunden in
/-- **Frage:** Sie sind in Rufbereitschaft zu Hause und werden nicht gerufen. Zählt das als Dienstzeit?
**Antwort:** Nein, Rufbereitschaft gilt nicht als Dienstzeit. Werden Sie zum Dienst geholt, zählt diese Zeit als Dienstzeit. -/
theorem frage_rufbereitschaft :
    istDienstzeit .rufbereitschaft = some false ∧ istDienstzeit .rufbereitschaftEinsatz = some true := by decide

open AustrianLawLean.OoeLVBG.Familienfreistellung in
/-- **Frage:** Sie pflegen seit Jänner ein schwerst erkranktes Kind und haben fünf Monate Familienhospiz gehabt. Können Sie um weitere
vier Monate verlängern?
**Antwort:** Ja, insgesamt sind bei einem schwerst erkrankten Kind neun Monate möglich. Bei der Sterbebegleitung eines Angehörigen
wären es nur sechs. -/
theorem frage_hospiz_kind : hospizZulaessig ⟨2026, 6, 1⟩ .krankesKind true 4 5 0 = some true := by decide

open AustrianLawLean.OoeLVBG.Familienfreistellung in
/-- **Frage:** Ihre Mutter hat Pflegegeld der Stufe 2, sie ist nicht demenziell erkrankt. Sie sind seit zwei Jahren beim Land. Haben Sie
Anspruch auf Pflegekarenz?
**Antwort:** Nein, dafür braucht es mindestens die Stufe 3. Bei Demenz oder bei Minderjährigen genügt Stufe 1. -/
theorem frage_pflegegeld_stufe2 :
    pflegekarenz { muster with stufe := 2, dienstMonate := 24 } = some .nein := by decide

open AustrianLawLean.OoeLVBG.Familienfreistellung in
/-- **Frage:** Ihr Kind wird am 1. Juni 2026 geboren. Dürfen Sie noch bis Ende Oktober Frühkarenz nehmen?
**Antwort:** Nein, die Frühkarenz reicht grundsätzlich bis zum 31. August, dem Ende des dritten Lebensmonats. Ob eine Verlängerung um
höchstens vier Wochen darüber hinausgehen darf, ist offen; Ende Oktober ist jedenfalls zu spät. -/
theorem frage_fruehkarenz : imZeitfenster (.geburt ⟨2026, 6, 1⟩) ⟨2026, 9, 1⟩ ⟨2026, 10, 31⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis hat im Jahr 2000 begonnen und dauert 27 Jahre. Sie kündigen selbst, ohne besonderen Anlass. Bekommen
Sie die Abfertigung?
**Antwort:** Nein, bei Selbstkündigung ohne wichtigen Grund besteht kein Anspruch. Es gibt Ausnahmen, etwa eine Kündigung aus wichtigem
Grund, nach der Geburt eines Kindes, vor dem Ende einer Karenz, bei Heirat oder bei Pensionierung. -/
theorem frage_selbstkuendigung :
    anspruch { muster with art := .kuendigungSelbst } = some .keine := by decide

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis begann im Jahr 2000, der Dienstgeber kündigt Sie nach 27 Jahren ohne eigenes Verschulden. Ihr letzter
Monatsbezug samt Kinderbeihilfe ist 3 000 Euro. Bekommen Sie 36 000 Euro?
**Antwort:** Ja, nach 25 Jahren beträgt die Abfertigung das Zwölffache. Das gilt nur, wenn der Kündigungsgrund nicht zu den Gründen
gehört, die den Anspruch ausschließen. -/
theorem frage_zwoelffaches : anspruch muster = some (.abfertigung 3600000) := by decide

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis wurde am 15. Jänner 2026 gekündigt. Sie verlangen am 1. August 2026 schriftlich, aber nicht vor
Gericht, eine Zahlung aus dem Ende. Ist die Frist gewahrt?
**Antwort:** Nein, seit August 2021 muss man vor Gericht gehen. Die sechs Monate beginnen ab dem Zugang der Kündigung, bei später fälligen
Ansprüchen ab der Fälligkeit. Vor dem 1. August 2021 genügte nach dem Obersten Gerichtshof jede Form. -/
theorem frage_schriftlich_genuegt_nicht :
    rechtzeitigGeltend false false ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ ⟨2026, 3, 31⟩ ⟨2026, 8, 1⟩ (argKalender .offen) = some .nein := by
  decide +kernel

open AustrianLawLean.OoeLVBG.Abfertigung in
/-- **Frage:** Sie sind eine Frau, seit dem Jahr 2000 ununterbrochen beim Land und kündigen am Tag Ihres 60. Geburtstags. Bekommen Sie die
Abfertigung?
**Antwort:** Offen, denn ob das 60. Lebensjahr am Geburtstag selbst schon vorbei ist, wird unterschiedlich gelesen. Kündigen Sie einen Tag
später, besteht der Anspruch.
-/
theorem frage_am_geburtstag :
    anspruch { muster with art := .kuendigungSelbst, abs5 := some (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 10⟩) } = none ∧
    anspruch { muster with art := .kuendigungSelbst, abs5 := some (.alter true ⟨1966, 3, 10⟩ ⟨2026, 3, 11⟩) }
      = some (.abfertigung 3600000) := by decide +kernel

end AustrianLawLean.Fragen.OoeLandesbedienstete2
