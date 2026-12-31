import AustrianLawLean.Berufsanerkennung.Fristen

/-!
# Oberösterreich: Fristen nach dem Oö. Berufsqualifikationen-Anerkennungsgesetz (Oö. BQAG)

Landesrecht Oberösterreich, Gesetzesnummer 20000917 (RIS: Oö. Berufsqualifikationen-Anerkennungsgesetz). Modelliert sind die
Bestätigung des Empfangs und die Entscheidung über die Anerkennung (§ 11 Abs 1 und 2), die Dokumentenprüfung und die Ausstellung
des Europäischen Berufsausweises für die Niederlassung (§ 20 Abs 1, 2, 3, 5 und 6), die Ausstellung des Europäischen
Berufsausweises für die Dienstleistung (§ 21 Abs 1 und 2) und die Entscheidung über die Überprüfung der Berufsqualifikation vor
einer Dienstleistung (§ 15 Abs 2) und die Folge, wenn dazu kein Bescheid ergeht (§ 15 Abs 5). Die gemeinsamen Bausteine stehen in `Berufsanerkennung.Fristen`.

## Geltungsbeginn

Alle hier modellierten Bestimmungen (§§ 11, 15, 20 und 21) gelten nach der RIS-Liste der Fassungen seit 21. Juli 2017 (`LOO40017915`,
`LOO40017919`, `LOO40017924`, `LOO40017925`), ohne frühere Fassung. Vor dem 21. Juli 2017 gibt es keine Antwort (`none`).

## Lesarten

* **Monate und Wochen (Annahme).** Wie in `KBQAG.Fristen` und `Berufsanerkennung.Fristen`: vollendete Monate, drei Wochen sind 21
  Tage; der Beginntag zählt nicht mit.
* **Freier Endtag.** Samstag, Sonntag und Feiertag rücken auf den nächsten Werktag (§ 33 Abs 2 AVG, wie in `Berufsanerkennung`); das
  Landesgesetz sagt dazu nichts. Der Karfreitag und der 24. Dezember bleiben `offen`, weil offen ist, ob dafür § 33 Abs 2 AVG
  oder Art 5 EuFrÜb gilt.
* **Beginn der Frist in § 15 Abs 2 und § 21 Abs 1.** Bei § 15 Abs 2 läuft die Frist „nach Eingang der Anzeige … sowie der vollständigen
  Vorlage der Unterlagen“; gerechnet wird ab dem späteren der beiden Tage (Lesart wie in `KBQAG.pruefungBeginn`). Bei § 21 Abs 2 beginnt
  die Frist mit dem Eingang der fehlenden Dokumente oder nach Ablauf der einwöchigen Frist des Art 4b Abs 3 der Richtlinie 2005/36/EG;
  der Tag ist Eingabe.
* **Schwierigkeiten (§ 15 Abs 2, Schlussteil).** Ist wegen besonderer Schwierigkeiten eine Überprüfung innerhalb eines Monats nicht
  möglich, ist das innerhalb dieses Monats mitzuteilen, die Schwierigkeiten sind innerhalb eines Monats zu beheben, und der Bescheid
  ergeht innerhalb von zwei Monaten danach. Die Eingabe `schwierigkeiten` heißt: innerhalb der Monatsfrist mit Begründung
  mitgeteilt. Ist sie nicht gegeben (`nein`), gilt die
  Monatsfrist. Ist sie gegeben oder ungeklärt, bleibt die Antwort nach dem Monat `offen`, weil die verlängerte Frist hier nicht gerechnet wird.
* **Verlängerung (§ 20 Abs 6).** „einmalig um zwei Wochen“; eine zweite nur bei „unbedingter Notwendigkeit“. Wie in `KBQAG.ausweisNiederlassung`
  eine Eingabe (`verlaengerungen`, `zweiteBegruendet`).
* **Frühjahr 2020.** Nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz (§§ 1, 2) sind Fristen der Behörde für die Zeit vom
  22. März bis 30. April 2020 gehemmt oder verlängert; die Fristen rechnen `Berufsanerkennung.verfahrensfrist` (dort
  `Grundlagen.GrundverkehrFrist`): Eine Frist, die diesen Zeitraum berührt, ist bis zum verlängerten Ende `offen`.
* **Zugang oder Eingang (§ 20 Abs 2 und 3).** Der Tag, an dem der Antrag des Herkunftsstaats bei der Behörde eingeht, ist `zugang`.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Website des RIS, Suchworte mit Gesetzesnamen; VwGH, OGH, LVwG, VfGH, BVwG): kein Treffer, der das
Gesetz nennt. Zu „Europäischer Berufsausweis“ (VwGH) und „Berufsqualifikation“ mit „vier Monaten“ (LVwG) gibt es Treffer, die nach der
Kurzbeschreibung andere Gesetze betreffen; keiner ist gelesen. Zu § 33 AVG mit „Berufsqualifikation“ (VwGH): kein Treffer. Deshalb steht
hier kein Rechtssatz; die Lesarten sind Annahmen des Modells, keine Rechtsprechung.

## Nicht modelliert

* § 15 Abs 2 Z 1 und 2 und Abs 3 und 4: die Entscheidungen selbst (ohne Überprüfung, mit Eignungsprüfung), die Eignungsprüfung und
  die Frist des Bescheids über sie (Abs 4: ein Monat nach der Entscheidung nach Abs 2 Z 2 lit a, nicht gerechnet).
* §§ 13 und 14 (Anzeige, Meldepflichten): keine Frist, die hier gerechnet wird.
* § 20 Abs 4 (Anforderung weiterer Informationen innerhalb von zwei Wochen) und die Ablehnung bei Ausbleiben: nicht gerechnet.
* § 21 Abs 3 bis 7 (Erweiterung auf andere Mitgliedstaaten, Anzeige nach 18 Monaten, gelegentliche Erbringung): nicht gerechnet.
* § 21 Abs 8: Entscheidung des Landesverwaltungsgerichts binnen sechs Wochen (Beschwerde ohne Beschwerdevorentscheidung): Frist eines
  anderen Organs, nicht gerechnet.
* § 11 Abs 1 („innerhalb eines Monats ab Einreichung des Antrags den Empfang der Unterlagen zu bestätigen“) ist in
  `einreichungBestaetigt` gerechnet.
* § 7 Abs 7 (Eignungsprüfung innerhalb von sechs Monaten nach der Vorschreibung) und § 24 Abs 6 (Bestätigungen innerhalb von
  zwei Monaten für im Land erworbene Qualifikationen): Fristen, die hier nicht gerechnet sind.
* §§ 17 bis 19 (Verfahren, Datenverarbeitung): nicht gerechnet, auch nicht die Fristen darin (§ 17 Abs 4 zwei Wochen, § 18 Abs 3
  eine Woche).
* Warnungen über das IMI binnen drei Tagen (§ 26 Oö. BQAG, Löschung binnen drei Tagen): nicht gerechnet.
* § 21 Abs 2 Satz 2 (Abweisung innerhalb der Frist): die Gegenseite der Fristfunktion ist nicht als eigene Funktion gerechnet.
* § 20 Abs 1 nennt die Fälle des § 17 Abs 4 Z 1; Z 1 ist dort die Dienstleistung nach § 15 Abs 1 in einem anderen Mitgliedstaat,
  Z 2 die Niederlassung. Die Dokumentenprüfung passt also auch für die Dienstleistung; auffällig ist nur, dass Z 2 fehlt. Gerechnet
  ist die Monatsfrist, ohne sie auf einen der beiden Fälle zu beschränken.

Keine Rechtsauskunft. Siehe README.

Stellen ohne Modell:

@nicht-modelliert 20000917/p15@LOO40017919/abs1: Voraussetzung der Überprüfung (Tätigkeit, die Gesundheit oder Sicherheit berührt): als Voraussetzung genannt, nicht geprüft.
@nicht-modelliert 20000917/p15@LOO40017919/abs3: Vorschreibung und Bekanntgabe der Eignungsprüfung: Ergebnis der Überprüfung, keine Frist.
@nicht-modelliert 20000917/p15@LOO40017919/abs4: Eignungsprüfung und Bescheid binnen eines Monats: noch nicht gerechnet.
@nicht-modelliert 20000917/p20@LOO40017924/abs1/satz2, 20000917/p20@LOO40017924/abs1/satz3, 20000917/p20@LOO40017924/abs6/satz2: Übermittlung, Benachrichtigung und Unterrichtung: keine eigene Zahl oder Frist.
@nicht-modelliert 20000917/p20@LOO40017924/abs4: Anforderung weiterer Informationen innerhalb von zwei Wochen und Ablehnung bei Ausbleiben: noch nicht gerechnet.
@nicht-modelliert 20000917/p20@LOO40017924/abs7: Ersetzt den Antrag auf Anerkennung: Verfahrenswirkung ohne Zahl oder Frist.
@nicht-modelliert 20000917/p21@LOO40017925/abs1/satz2, 20000917/p21@LOO40017925/abs1/satz3, 20000917/p21@LOO40017925/abs2/satz2: Benachrichtigung, Gültigkeit von 18 Monaten und Abweisung: die Gültigkeitsdauer und die Abweisung sind noch nicht gerechnet.
@nicht-modelliert 20000917/p21@LOO40017925/abs3, 20000917/p21@LOO40017925/abs4, 20000917/p21@LOO40017925/abs5, 20000917/p21@LOO40017925/abs6, 20000917/p21@LOO40017925/abs7: Erweiterung, Anzeige nach 18 Monaten, Aktualisierung und gelegentliche Erbringung: nicht gerechnet.
@nicht-modelliert 20000917/p21@LOO40017925/abs8: Frist des Landesverwaltungsgerichts von sechs Wochen: Frist eines anderen Organs, nicht gerechnet.

-/

-- Modultabelle: §§ 11, 15, 20, 21 Oö. BQAG | `anerkennungEntschieden`, `ausweisNiederlassung`, `ausweisDienstleistung`, `pruefungEntschieden`, `zulaessigNachFristablauf`

namespace AustrianLawLean.OoeBQAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Inkrafttreten der §§ 11, 15, 20 und 21 am 21. Juli 2017 (RIS-Liste der Fassungen; keine frühere Fassung). -/
def inkraft : Datum := ⟨2017, 7, 21⟩

/-- § 11 Abs 1: der Empfang der Unterlagen ist „innerhalb eines Monats ab Einreichung des Antrags“ zu bestätigen.

    @key 20000917/p11@LOO40017915/abs1 -/
def einreichungBestaetigt (einreichung tag : Datum) : Option Wertung :=
  abFassung inkraft einreichung (verfahrensfrist einreichung (einreichung.plusMonate 1) tag)

/-- § 11 Abs 2: die Entscheidung über die Anerkennung „innerhalb von vier Monaten ab vollständiger Einreichung“.

    @key 20000917/p11@LOO40017915/abs2 -/
def anerkennungEntschieden (vollstaendig tag : Datum) : Option Wertung :=
  abFassung inkraft vollstaendig (rechtzeitigEntschieden vollstaendig tag 4 false)

/-- § 20 Abs 1: die Echtheit und Gültigkeit der Dokumente ist „innerhalb eines Monats ab vollständiger Vorlage der Dokumente“ zu prüfen.

    @key 20000917/p20@LOO40017924/abs1/satz1 -/
def dokumentenpruefung (vollstaendig tag : Datum) : Option Wertung :=
  abFassung inkraft vollstaendig (verfahrensfrist vollstaendig (vollstaendig.plusMonate 1) tag)

/-- § 20 Abs 2 (ein Monat nach dem Zugang des Antrags, §§ 8 und 9), Abs 3 (zwei Monate nach dem Eingang, § 7): der Europäische
    Berufsausweis für die Niederlassung. `monate` ist 1 oder 2; `verlaengerungen` und `zweiteBegruendet` nach § 20 Abs 6.

    @key 20000917/p20@LOO40017924/abs2, 20000917/p20@LOO40017924/abs3, 20000917/p20@LOO40017924/abs6/satz1, 20000917/p20@LOO40017924/abs6/satz3 -/
def ausweisNiederlassung (zugang tag : Datum) (monate verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if Datum.le inkraft zugang then ausstellungRechtzeitig zugang tag monate verlaengerungen zweiteBegruendet else none

/-- § 20 Abs 5: gilt der Europäische Berufsausweis als ausgestellt, weil die Frist ohne Entscheidung abgelaufen ist (Gegenseite
    von `ausweisNiederlassung`). `nein` schließt die Fiktion wegen versäumter Eignungsprüfung (§ 20 Abs 5 mit § 7 Abs 7) nicht aus.

    @key 20000917/p20@LOO40017924/abs5 -/
def ausweisNiederlassungFiktiv (zugang tag : Datum) (monate verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if Datum.le inkraft zugang then ausstellungFiktiv zugang tag monate verlaengerungen zweiteBegruendet else none

/-- § 21 Abs 1 und 2: der Europäische Berufsausweis für Dienstleistungen „innerhalb von drei Wochen“ ab `beginn` (Eingabe, siehe Kopf).
    Der Beginntag zählt nicht mit. Vorausgesetzt, nicht geprüft: Niederlassung im Land, Leistung außerhalb, keine Tätigkeit nach
    § 15 Abs 1 und ein Durchführungsrechtsakt für den Beruf.

    @key 20000917/p21@LOO40017925/abs1/satz1, 20000917/p21@LOO40017925/abs2/satz1 -/
def ausweisDienstleistung (beginn tag : Datum) : Option Wertung :=
  abFassung inkraft beginn (verfahrensfrist beginn (beginn.plusTage 21) tag)

/-- Lesart zu § 15 Abs 2 („nach Eingang der Anzeige … sowie der vollständigen Vorlage der Unterlagen“): der spätere Tag beginnt. -/
def pruefungBeginn (anzeige vollstaendig : Datum) : Datum :=
  if Datum.le anzeige vollstaendig then vollstaendig else anzeige

/-- § 15 Abs 2: die Behörde hat „längstens innerhalb eines Monats nach Eingang der Anzeige … sowie der vollständigen Vorlage der
    Unterlagen mit Bescheid zu entscheiden“. Ohne besondere Schwierigkeiten (`schwierigkeiten = nein`) gilt die Monatsfrist mit
    Verschiebung auf einen Werktag. Mit Schwierigkeiten (`ja`, `offen`) ist die Antwort nach dem Monat `offen`, weil die Schlussfrist
    des Schlussteils hier nicht gerechnet wird. Bis zum (auf den Werktag gerückten) Monatsende ist die Antwort in jedem Fall `ja`.

    @key 20000917/p15@LOO40017919/abs2 -/
def pruefungEntschieden (anzeige vollstaendig tag : Datum) (schwierigkeiten : Wertung) : Option Wertung :=
  let b := pruefungBeginn anzeige vollstaendig
  abFassung inkraft b
    (match schwierigkeiten with
      | .nein => verfahrensfrist b (b.plusMonate 1) tag
      | _ => rechtzeitigEntschieden b tag 1 true)

/-- § 15 Abs 5: „Erlässt die Behörde keinen Bescheid gemäß Abs. 2 innerhalb der … Fristen, so ist die Ausübung der … Tätigkeit im
    Rahmen der Dienstleistungsfreiheit zulässig.“ Zulässig auf diesem Weg (`ja`), wenn die Frist des Abs 2 am Tag `tag` abgelaufen
    ist, ohne dass bis dahin ein Bescheid (`bescheid`, Tag der Erlassung) rechtzeitig erging; ein rechtzeitiger Bescheid gibt `nein`.
    Ist die Frist wegen Schwierigkeiten ungewiss, bleibt `offen`. Vorausgesetzt ist eine Tätigkeit nach § 15 Abs 1.

    @key 20000917/p15@LOO40017919/abs5 -/
def zulaessigNachFristablauf (anzeige vollstaendig tag : Datum) (schwierigkeiten : Wertung) (bescheid : Option Datum) :
    Option Wertung :=
  let fristAblauf : Option Wertung :=
    (pruefungEntschieden anzeige vollstaendig tag schwierigkeiten).map Wertung.nicht
  match bescheid with
  | none => fristAblauf
  | some d =>
    match pruefungEntschieden anzeige vollstaendig d schwierigkeiten with
    | some .ja => some .nein
    | some .nein => fristAblauf
    | some .offen => some .offen
    | none => none

/-! ## Sätze -/

/-- Beispiel (§ 15 Abs 5): Anzeige und Unterlagen am 2. und 10. Februar 2026, Ende 10. März. Ohne Bescheid ist die Tätigkeit ab
    11. März zulässig, am 10. März noch nicht; ein rechtzeitiger Bescheid schließt den Weg aus, ein verspäteter nicht. -/
example : zulaessigNachFristablauf ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .nein none = some .ja ∧
    zulaessigNachFristablauf ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 10⟩ .nein none = some .nein ∧
    zulaessigNachFristablauf ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 20⟩ .nein (some ⟨2026, 3, 9⟩) = some .nein ∧
    zulaessigNachFristablauf ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 20⟩ .nein (some ⟨2026, 3, 11⟩) = some .ja ∧
    zulaessigNachFristablauf ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .offen none = some .offen ∧
    zulaessigNachFristablauf ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 6, 11⟩ .ja (some ⟨2026, 5, 1⟩) = some .offen ∧
    zulaessigNachFristablauf ⟨2017, 7, 20⟩ ⟨2017, 7, 20⟩ ⟨2017, 9, 1⟩ .nein none = none ∧
    zulaessigNachFristablauf ⟨2017, 7, 20⟩ ⟨2017, 7, 20⟩ ⟨2017, 9, 1⟩ .nein (some ⟨2017, 8, 1⟩) = none := by
  decide +kernel

/-- Beispiel (Bestätigung): Einreichung am 10. März 2026, Ende 10. April 2026 (Freitag); am 11. April ist die Bestätigung verspätet. -/
example : einreichungBestaetigt ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = some .ja ∧
    einreichungBestaetigt ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Anerkennung): Vollständig am 15. Jänner 2026, Ende 15. Mai 2026 (Freitag). Am 16. Mai ist die Entscheidung verspätet. -/
example : anerkennungEntschieden ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    anerkennungEntschieden ⟨2026, 1, 15⟩ ⟨2026, 5, 16⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Dokumentenprüfung): Vollständige Vorlage am 10. März 2026, ein Monat, Ende 10. April 2026 (Freitag). Am 11. April ist
    die Prüfung verspätet. -/
example : dokumentenpruefung ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = some .ja ∧
    dokumentenpruefung ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Niederlassung, Verlängerung): Zugang am 10. März 2026, ein Monat, Ende 10. April 2026. Mit einer Verlängerung um zwei
    Wochen bleibt das Ende bis zum 24. April `offen`; ab dem 25. April ist es verspätet. -/
example : ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false = some .ja ∧
    ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false = some .nein ∧
    ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 1 false = some .offen ∧
    ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 25⟩ 1 1 false = some .nein := by
  decide +kernel

/-- Beispiel (Dienstleistung, Wochenende): Beginn am Sonntag, 1. März 2026; die Frist von drei Wochen endet am Sonntag, 22. März, also
    am Montag, 23. März. Am 24. März ist die Ausstellung verspätet. -/
example : ausweisDienstleistung ⟨2026, 3, 1⟩ ⟨2026, 3, 23⟩ = some .ja ∧
    ausweisDienstleistung ⟨2026, 3, 1⟩ ⟨2026, 3, 24⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Prüfung, Schwierigkeiten): Anzeige am 2. Februar 2026, Unterlagen am 10. Februar 2026, Ende 10. März 2026. Ohne
    Schwierigkeiten ist der 11. März verspätet; mit Schwierigkeiten (ungeklärt) bleibt er `offen`. -/
example : pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 10⟩ .nein = some .ja ∧
    pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .nein = some .nein ∧
    pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .offen = some .offen := by
  decide +kernel

/-- Beispiel (Prüfung, Wochenende): Das Monatsende fällt auf Sonntag, 10. Mai 2026; der Montag ist auch bei ungeklärten
    Schwierigkeiten rechtzeitig. -/
example : pruefungEntschieden ⟨2026, 4, 10⟩ ⟨2026, 4, 10⟩ ⟨2026, 5, 11⟩ .offen = some .ja := by
  decide +kernel

/-- Mitgeteilte oder ungeklärte Schwierigkeiten verschlechtern nichts: Was ohne sie rechtzeitig ist, ist es auch mit ihnen. -/
theorem ooe_pruefung_schwierigkeiten_nie_strenger (a v tag : Datum) (s : Wertung)
    (h : pruefungEntschieden a v tag .nein = some .ja) : pruefungEntschieden a v tag s = some .ja := by
  cases s
  case nein => exact h
  all_goals
    unfold pruefungEntschieden abFassung at h ⊢
    unfold rechtzeitigEntschieden entscheidungsEnde
    dsimp only at h ⊢
    split at h
    · simp_all
    · simp at h

/-- Ausgewiesen (entfaltet die Definition): Eine zweite Verlängerung des Europäischen Berufsausweises für die Niederlassung ohne
    besonderen Grund ist unmöglich, vor und nach dem Stichtag. -/
theorem ooe_zweite_verlaengerung_ohne_grund (z t : Datum) (m : Nat) :
    ausweisNiederlassung z t m 2 false = none := by
  unfold ausweisNiederlassung
  split
  · exact zweite_verlaengerung_ohne_grund z t m
  · rfl

/-- Beispiel (vor dem Stichtag): Eine Anerkennung mit Einreichung vor dem 21. Juli 2017 hat keine Antwort. -/
example : anerkennungEntschieden ⟨2017, 7, 20⟩ ⟨2017, 11, 20⟩ = none := by
  decide +kernel

end AustrianLawLean.OoeBQAG
