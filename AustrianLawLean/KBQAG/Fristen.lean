import AustrianLawLean.Berufsanerkennung.Fristen

/-!
# Kärnten: Fristen nach dem Kärntner Berufsqualifikationen-Anerkennungsgesetz (K-BQAG)

Landesrecht Kärnten, Gesetzesnummer 20000212 (RIS: Kärntner Berufsqualifikationen-Anerkennungsgesetz, K-BQAG). Modelliert sind
die Bestätigung des Einlangens und die Entscheidung über die Anerkennung (§ 12 Abs 1 und 2), die Dokumentenprüfung und die
Ausstellung des Europäischen Berufsausweises für die Niederlassung (§ 12a Abs 1, 2, 3, 5 und 6), die Ausstellung des Europäischen Berufsausweises für die
Dienstleistung (§ 16a Abs 1 und 2) und die Entscheidung über die Überprüfung der Berufsqualifikation vor einer Dienstleistung
(§ 16 Abs 3). Die gemeinsamen Bausteine (Monate, Verlängerung, Fiktion, Frühjahr 2020) stehen in `Berufsanerkennung.Fristen`.

## Geltungsbeginn

Gerechnet wird nach den Fassungen laut RIS (Stand 29. Dezember 2026). Die Fristen der §§ 12, 12a und 16a haben in allen gelesenen Fassungen denselben
Wortlaut gehabt:

* § 12 Abs 1 und 2 (Verfahrensvorschriften für die Anerkennung): seit 1. März 2009 (bis 30. Oktober 2020) und seit
  31. Oktober 2020 (`LKT40015068`); beide Fassungen: „längstens innerhalb eines Monats“ und „innerhalb von vier Monaten“.
* § 12a Abs 1, 2, 3, 5 und 6 (Europäischer Berufsausweis-Niederlassung): seit 18. Jänner 2016 (im RIS nachgelesen); die Fassung seit
  1. Dezember 2018 (`LKT40012573`) hat dieselben Fristen.
* § 16a Abs 1 und 2 (Europäischer Berufsausweis-Dienstleistung): seit 18. Jänner 2016 (im RIS nachgelesen); die Fassung seit
  1. Dezember 2018 (`LKT40012574`) hat dieselben Fristen.
* § 16 Abs 3 (Überprüfung der Berufsqualifikation): seit 18. Jänner 2016 (`LKT40010612`). Die Fassung vom 1. März 2009
  bis 17. Jänner 2016 war anders (Zeitplan, zwei Monate) und ist nicht gerechnet; für Verfahren davor gibt es keine Antwort (`none`).

Vor dem jeweiligen Stichtag antwortet die Funktion mit `none`. Die Stichtage stehen in den Funktionen (`inkraft…`).

## Lesarten

* **Monate (Annahme).** Wie in `Berufsanerkennung.Fristen`: vollendete Monate, der Tag des Ereignisses zählt nicht mit, der
  Tag mit derselben Zahl im Zielmonat endet die Frist (ohne solchen Tag der letzte Tag des Monats).
* **Wochen (Annahme).** Drei Wochen sind 21 Tage ab dem Tag des Beginns; der Beginntag zählt nicht mit.
* **Freier Endtag.** Samstag, Sonntag und Feiertag rücken auf den nächsten Werktag (§ 33 Abs 2 AVG, nach VwGH Ra 2018/14/0286
  auch für Behördenfristen, wie in `Berufsanerkennung.Fristen`). Der Karfreitag und der 24. Dezember bleiben `offen`, weil
  offen ist, ob dafür § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt. Das
  Landesgesetz sagt dazu nichts.
* **Beginn der Frist in § 16 Abs 3.** Die Frist läuft „nach Eingang der erstmaligen Anzeige … sowie der vollständigen Vorlage der
  Unterlagen“. Gerechnet wird ab dem späteren der beiden Tage (Lesart: „sowie“ nennt beide Voraussetzungen).
* **Beginn der Frist in § 16a Abs 2.** Die Frist beginnt mit dem Eingang der fehlenden Dokumente oder nach Ablauf der einwöchigen
  Frist des Art 4b Abs 3 der Richtlinie 2005/36/EG. Welche der beiden Alternativen gilt, hängt an den Tatsachen; der Tag des
  maßgeblichen Ereignisses ist Eingabe (`beginn`). Sind alle Unterlagen von Anfang an vollständig, beginnt die Frist nicht am Tag
  der Vorlage, und das Modell rechnet sie dann nicht ab diesem Tag.
* **Umfang des Europäischen Berufsausweises für Dienstleistungen (§ 16a Abs 1).** Gemeint sind Niedergelassene in Kärnten, die
  außerhalb Kärntens Dienstleistungen erbringen wollen (§ 4a Abs 2), nicht die Überprüfung nach § 16.
* **Verlängerung (§ 12a Abs 6).** „einmalig um zwei Wochen“, eine zweite nur „in Fällen unbedingter Notwendigkeit“. Ob und
  warum verlängert wurde, ist eine Tatsache und wird eingegeben (`verlaengerungen`, `zweiteBegruendet`). Der Wortlaut sagt „um zwei
  Wochen“; das Modell rechnet die Verlängerung nur als Obergrenze (Lesart, konservativ): zwischen dem ursprünglichen Ende und dem
  um die Verlängerungen erweiterten Ende ist die Antwort `offen`, nicht `ja`.
* **Frühjahr 2020.** Nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz (§§ 1, 2) sind Fristen der Behörde für die Zeit vom
  22. März bis 30. April 2020 gehemmt oder verlängert; die Fristen rechnen `Berufsanerkennung.verfahrensfrist`: Eine Frist, die
  diesen Zeitraum berührt, ist bis zum verlängerten Ende `offen`.
* **Zugang oder Eingang (§ 12a Abs 2 und 3).** Der Tag, an dem der Antrag des Herkunftsstaats bei der Behörde
  ankommt, wird als `zugang` eingegeben.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Website des RIS, Suchworte mit Gesetzesnamen; VwGH, OGH, LVwG, VfGH, BVwG): kein Treffer, der das
Gesetz nennt. Zu „Europäischer Berufsausweis“ (VwGH) und „Berufsqualifikation“ mit „vier Monaten“ (LVwG) gibt es Treffer, die nach der
Kurzbeschreibung andere Gesetze betreffen; keiner ist gelesen. Zu § 33 AVG mit „Berufsqualifikation“ (VwGH): kein Treffer. Deshalb steht
hier kein Rechtssatz; die Lesarten sind Annahmen des Modells, keine Rechtsprechung.

## Nicht modelliert

* § 4a bis § 4e, § 12a Abs 4, § 16a Abs 3 bis 7 (IMI-Verfahren, Anforderung weiterer Informationen, Erweiterung des Europäischen
  Berufsausweises, Anzeige nach 18 Monaten): nicht gerechnet, auch nicht die Fristen darin (§ 4a Abs 4 zwei Wochen, § 4b Abs 3
  eine Woche).
* § 16 Abs 5 (Bescheid binnen eines Monats): nicht modelliert. Er verweist auf „§ 3 Abs. 1 Z 2 lit. a“; § 3 Abs 1 hat keine
  solche Stelle (gemeint ist wohl Abs 3 Z 2 lit a).
* § 12a Abs 6 ist in `ausweisNiederlassung` gerechnet; der Eignungstest nach § 7 Abs 6 (sechs Monate) ist nicht gerechnet.
* § 16a Abs 8: Entscheidung des Landesverwaltungsgerichts binnen sechs Wochen (Beschwerde ohne Beschwerdevorentscheidung):
  Frist eines anderen Organs, nicht gerechnet.
* § 16 Abs 1, 2 und 4: Voraussetzungen der Überprüfung und Anhörung der Interessenvertretung.
* § 16 Abs 3 Schlussteil: modelliert als Eingabe `schwierigkeiten`; die verlängerte Frist (Mitteilung, Behebung, zwei Monate) ist
  nicht gerechnet, nach dem Monat bleibt die Antwort bei `ja`/`offen` `offen`.
* § 17 Abs 1 lit a und § 16 Abs 3 Satz 2 (Zulässigkeit der Dienstleistung nach Fristablauf ohne Bescheid): nicht als eigene Funktion
  gerechnet; die Gegenseite dieser Fristfunktionen ist vom Gesetzgeber an die Bedingung „kein Bescheid“ gebunden und wird nicht geprüft.
* § 12 Abs 2 „unverzüglich“: ein Wort ohne Zahl, keine Frist; nur die vier Monate sind gerechnet.
* § 12a Abs 5 zweiter Teil (Eignungstest nicht innerhalb der Frist nach § 7 Abs 6): gehört zur Fiktion nach § 12a Abs 5, die Frist des
  § 7 Abs 6 (sechs Monate) ist nicht modelliert.
* § 7 Abs 6 (Eignungsprüfung innerhalb von sechs Monaten) und § 19a Abs 6 (Bestätigungen innerhalb von zwei Monaten): Fristen, die
  hier nicht gerechnet sind; § 11 Abs 6 (Bescheinigungen, die nicht älter als drei Monate sein dürfen) ist keine Frist der Behörde.
* §§ 11 Abs 1 bis 5, 13, 14, 15 (Unterlagen, Berufsbezeichnungen, Anzeigepflichten): keine Frist, die hier gerechnet wird.
* § 19b Abs 2 und 5 (Warnung über das IMI binnen drei Tagen, Löschung binnen drei Tagen): nicht gerechnet.
* § 12 Abs 1: gerechnet ist nur die Monatsfrist der Bestätigung; eine Rechtsfolge ihrer Versäumung nennt das Gesetz nicht.

Keine Rechtsauskunft. Siehe README.

Stellen ohne Modell:

@nicht-modelliert 20000212/p12/abs3: Verweis auf § 7 Kärntner Dienstleistungsgesetz für die elektronische Abwicklung: Form des Verfahrens, keine Frist.
@nicht-modelliert 20000212/p12a/abs1/satz2, 20000212/p12a/abs1/satz3, 20000212/p12a/abs6/satz2: Übermittlung und Verständigung der antragstellenden Person: keine eigene Zahl oder Frist.
@nicht-modelliert 20000212/p12a/abs4: Anforderung weiterer Informationen innerhalb von zwei Wochen und Ablehnung bei Ausbleiben: die Zwei-Wochen-Frist ist noch nicht gerechnet.
@nicht-modelliert 20000212/p12a/abs7: Ersetzt den Antrag auf Anerkennung: Verfahrenswirkung ohne Zahl oder Frist.
@nicht-modelliert 20000212/p16/abs1, 20000212/p16/abs2, 20000212/p16/abs4: Voraussetzungen der Überprüfung, Anhörung der Interessenvertretung und Vorschreibung der Eignungsprüfung: Entscheidungen der Behörde, hier nur die Fristen.
@nicht-modelliert 20000212/p16/abs5: Eignungsprüfung und Entscheidung binnen eines Monats: noch nicht gerechnet; der Verweis auf § 3 Abs 1 Z 2 lit a ist vermutlich fehlerhaft (gemeint wohl § 16 Abs 3 Z 2 lit a).
@nicht-modelliert 20000212/p16a/abs1/satz2, 20000212/p16a/abs1/satz3, 20000212/p16a/abs2/satz2: Verständigung, Gültigkeit von 18 Monaten und Abweisung: die Gültigkeitsdauer und die Abweisung sind noch nicht gerechnet.
@nicht-modelliert 20000212/p16a/abs3, 20000212/p16a/abs4, 20000212/p16a/abs5, 20000212/p16a/abs6, 20000212/p16a/abs7: Erweiterung auf weitere Mitgliedstaaten, Anzeige nach 18 Monaten, Aktualisierung und gelegentliche Erbringung: nicht gerechnet.
@nicht-modelliert 20000212/p16a/abs8: Frist des Landesverwaltungsgerichts von sechs Wochen: Frist eines anderen Organs, nicht gerechnet.

-/

-- Modultabelle: §§ 12, 12a, 16, 16a K-BQAG | `anerkennungEntschieden`, `ausweisNiederlassung`, `ausweisDienstleistung`, `pruefungEntschieden`

namespace AustrianLawLean.KBQAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Fassung des § 12 Abs 1 und 2 seit dem 1. März 2009; der Wortlaut ist bis heute gleich (RIS, `LKT40015068`). -/
def inkraftAnerkennung : Datum := ⟨2009, 3, 1⟩

/-- Fassung des § 12a seit dem 18. Jänner 2016; die Fristen sind bis heute gleich (im RIS nachgelesen). -/
def inkraftAusweisNiederlassung : Datum := ⟨2016, 1, 18⟩

/-- Fassung des § 16a seit dem 18. Jänner 2016; die Fristen sind bis heute gleich (im RIS nachgelesen). -/
def inkraftAusweisDienstleistung : Datum := ⟨2016, 1, 18⟩

/-- Fassung des § 16 seit dem 18. Jänner 2016 (`LKT40010612`); die frühere Fassung ist anders und nicht gerechnet. -/
def inkraftPruefung : Datum := ⟨2016, 1, 18⟩

/-- § 12 Abs 1: die Behörde hat „längstens innerhalb eines Monats nach dem Einlangen des Antrags“ dessen Einlangen zu bestätigen.
    Eine Frist der Behörde ab dem Einlangen; ob die Behörde sie einhält, hat keine weitere Rechtsfolge im Gesetz.

    @key 20000212/p12/abs1 -/
def einlangenBestaetigt (einlangen tag : Datum) : Option Wertung :=
  abFassung inkraftAnerkennung einlangen (verfahrensfrist einlangen (einlangen.plusMonate 1) tag)

/-- § 12 Abs 2: die Entscheidung über die Anerkennung „spätestens jedoch innerhalb von vier Monaten nach der vollständigen
    Vorlage der erforderlichen Unterlagen“. Ohne Verlängerung, die das Gesetz nicht vorsieht. `vollstaendig` ist der Tag der
    vollständigen Vorlage.

    @key 20000212/p12/abs2 -/
def anerkennungEntschieden (vollstaendig tag : Datum) : Option Wertung :=
  abFassung inkraftAnerkennung vollstaendig (rechtzeitigEntschieden vollstaendig tag 4 false)

/-- § 12a Abs 2 (ein Monat nach dem Zugang des Antrags, §§ 8 und 9) und Abs 3 (zwei Monate nach dem Eingang, § 7): der
    Europäische Berufsausweis für die Niederlassung. `monate` ist 1 oder 2; `verlaengerungen` und `zweiteBegruendet` nach
    § 12a Abs 6. Vor dem 18. Jänner 2016 `none`.

    @key 20000212/p12a/abs2, 20000212/p12a/abs3, 20000212/p12a/abs6/satz1, 20000212/p12a/abs6/satz3 -/
def ausweisNiederlassung (zugang tag : Datum) (monate verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if Datum.le inkraftAusweisNiederlassung zugang then
    ausstellungRechtzeitig zugang tag monate verlaengerungen zweiteBegruendet
  else none

/-- § 12a Abs 5: gilt der Europäische Berufsausweis als ausgestellt, weil die Frist ohne Entscheidung abgelaufen ist (Gegenseite
    von `ausweisNiederlassung`). `nein` schließt die Fiktion wegen versäumter Eignungsprüfung (§ 12a Abs 5 mit § 7 Abs 6) nicht aus.

    @key 20000212/p12a/abs5 -/
def ausweisNiederlassungFiktiv (zugang tag : Datum) (monate verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if Datum.le inkraftAusweisNiederlassung zugang then
    ausstellungFiktiv zugang tag monate verlaengerungen zweiteBegruendet
  else none

/-- § 12a Abs 1: die Echtheit und Gültigkeit der hinterlegten Dokumente ist „innerhalb eines Monats ab vollständiger Vorlage der
    Dokumente“ zu prüfen (Niederlassung, § 4a Abs 4 Z 1). Frist der Behörde ab `vollstaendig`.

    @key 20000212/p12a/abs1/satz1 -/
def dokumentenpruefung (vollstaendig tag : Datum) : Option Wertung :=
  abFassung inkraftAusweisNiederlassung vollstaendig (verfahrensfrist vollstaendig (vollstaendig.plusMonate 1) tag)

/-- § 16a Abs 1 und 2: der Europäische Berufsausweis für Dienstleistungen (Niedergelassene, § 4a Abs 2) „innerhalb von drei
    Wochen“ ab `beginn`. `beginn` ist der Tag, an dem die fehlenden Unterlagen eingehen, oder der Ablauf der einwöchigen Frist
    (Eingabe, siehe Kopf). Der Beginntag zählt nicht mit. Vorausgesetzt, nicht geprüft: Niederlassung in Kärnten, Leistung
    außerhalb, keine Tätigkeit nach § 16 Abs 1 und ein Durchführungsrechtsakt für den Beruf.

    @key 20000212/p16a/abs1/satz1, 20000212/p16a/abs2/satz1 -/
def ausweisDienstleistung (beginn tag : Datum) : Option Wertung :=
  abFassung inkraftAusweisDienstleistung beginn (verfahrensfrist beginn (beginn.plusTage 21) tag)

/-- Lesart zu § 16 Abs 3 („nach Eingang der erstmaligen Anzeige … sowie der vollständigen Vorlage der Unterlagen“): der spätere
    der beiden Tage beginnt die Frist. -/
def pruefungBeginn (anzeige vollstaendig : Datum) : Datum :=
  if Datum.le anzeige vollstaendig then vollstaendig else anzeige

/-- § 16 Abs 3: die Behörde hat „längstens innerhalb eines Monats“ zu entscheiden, ob die Überprüfung der Berufsqualifikation
    zur Eignungsprüfung führt oder ob die Dienstleistung ohne Prüfung zulässig ist. Ist wegen besonderer Schwierigkeiten eine
    Entscheidung in dieser Zeit nicht möglich, sagt das der Schlussteil: Das ist innerhalb des Monats mitzuteilen, die
    Schwierigkeiten sind binnen eines weiteren Monats zu beheben, und der Bescheid ergeht danach innerhalb von zwei Monaten.
    `schwierigkeiten` heißt: innerhalb der Monatsfrist mit Begründung mitgeteilt. `nein` rechnet die Monatsfrist; `ja` oder
    `offen` gibt `ja` bis zum (auf den Werktag gerückten) Monatsende und danach `offen`. Vor dem 18. Jänner 2016 `none`.

    @key 20000212/p16/abs3 -/
def pruefungEntschieden (anzeige vollstaendig tag : Datum) (schwierigkeiten : Wertung) : Option Wertung :=
  let b := pruefungBeginn anzeige vollstaendig
  abFassung inkraftPruefung b
    (match schwierigkeiten with
      | .nein => verfahrensfrist b (b.plusMonate 1) tag
      | _ => rechtzeitigEntschieden b tag 1 true)

/-! ## Sätze -/

/-- Beispiel (Anerkennung): Vollständig am 15. Jänner 2026, vier Monate, Ende 15. Mai 2026 (Freitag). Am 16. Mai ist die
    Entscheidung verspätet; das Gesetz sieht hier keine Verlängerung vor. -/
example : anerkennungEntschieden ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    anerkennungEntschieden ⟨2026, 1, 15⟩ ⟨2026, 5, 16⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Niederlassung, ein Monat): Zugang am 10. März 2026, Ende 10. April 2026 (Freitag). Mit einer Verlängerung um zwei
    Wochen bleibt bis zum 24. April ungewiss (`offen`); ab dem 25. April ist es verspätet. -/
example : ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false = some .ja ∧
    ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false = some .nein ∧
    ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 1 false = some .offen ∧
    ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 4, 25⟩ 1 1 false = some .nein := by
  decide +kernel

/-- Beispiel (Vor dem Stichtag): Ein Zugang am 1. Dezember 2015 hat keine Antwort nach der Fassung ab 18. Jänner 2016. -/
example : ausweisNiederlassung ⟨2015, 12, 1⟩ ⟨2015, 12, 20⟩ 1 0 false = none := by
  decide +kernel

/-- Beispiel (Dienstleistung, Wochenende): Beginn am Sonntag, 1. März 2026. Die Frist von drei Wochen endet am Sonntag, 22. März;
    der Werktag danach ist der 23. März. Am 24. März ist die Ausstellung verspätet. -/
example : ausweisDienstleistung ⟨2026, 3, 1⟩ ⟨2026, 3, 23⟩ = some .ja ∧
    ausweisDienstleistung ⟨2026, 3, 1⟩ ⟨2026, 3, 24⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Prüfung): Anzeige am 2. Februar 2026, vollständige Unterlagen erst am 10. Februar 2026. Die Frist läuft ab dem
    10. Februar und endet am 10. März 2026 (Dienstag). Am 11. März ist die Entscheidung verspätet. -/
example : pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 10⟩ .nein = some .ja ∧
    pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .nein = some .nein ∧
    pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .offen = some .offen := by
  decide +kernel

/-- Beispiel (Dokumentenprüfung): Vollständig am 10. März 2026, Ende 10. April 2026. -/
example : dokumentenpruefung ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = some .ja ∧
    dokumentenpruefung ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Prüfung, Wochenende): Das Monatsende fällt auf Sonntag, 10. Mai 2026. Am Montag, 11. Mai, ist die Entscheidung auch
    bei ungeklärten Schwierigkeiten rechtzeitig. -/
example : pruefungEntschieden ⟨2026, 4, 10⟩ ⟨2026, 4, 10⟩ ⟨2026, 5, 11⟩ .nein = some .ja ∧
    pruefungEntschieden ⟨2026, 4, 10⟩ ⟨2026, 4, 10⟩ ⟨2026, 5, 11⟩ .offen = some .ja := by
  decide +kernel

/-- Mitgeteilte oder ungeklärte Schwierigkeiten verschlechtern nichts: Was ohne sie rechtzeitig ist, ist es auch mit ihnen. -/
theorem krnt_pruefung_schwierigkeiten_nie_strenger (a v tag : Datum) (s : Wertung)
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
    besonderen Grund ist unmöglich, und zwar vor und nach dem Stichtag. -/
theorem krnt_zweite_verlaengerung_ohne_grund (z t : Datum) (m : Nat) :
    ausweisNiederlassung z t m 2 false = none := by
  unfold ausweisNiederlassung
  split
  · exact zweite_verlaengerung_ohne_grund z t m
  · rfl

/-- Beispiel (zweite Verlängerung mit Grund): Mit zwei Verlängerungen bleibt das Ende bis zum 8. Mai 2026 offen. -/
example : ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 5, 8⟩ 1 2 true = some .offen ∧
    ausweisNiederlassung ⟨2026, 3, 10⟩ ⟨2026, 5, 8⟩ 1 2 false = none := by
  decide +kernel

end AustrianLawLean.KBQAG
