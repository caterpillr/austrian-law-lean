import AustrianLawLean.Landtag.Fristen

/-!
# Steiermark: Anfragen, Besprechung, Befragung, Aktuelle Stunde und Fristen im Landtag (GeoLT 2005)

Keine Rechtsauskunft. Siehe README.

Quelle: Geschäftsordnung des Landtages Steiermark 2005 (GeoLT 2005, Gesetzesnummer 20000230). Fassungen (RIS-Text vom
30. 12. 2026): § 9 `LST40020252` (seit 19. August 2016), § 30 `LST40027897`, § 31 `LST40027898` und § 33 `LST40027900` (seit 26. Mai 2021), § 40 `LST40022301` (seit 1. Februar 2018),
§ 57 `LST40034695` (seit 29. August 2025), § 64 `LST40003909` und § 66 `LST40003911` (seit 25. Oktober 2005), § 67
`LST40027907` (seit 26. Mai 2021), § 68 `LST40020268` (seit 19. August 2016), § 69 `LST40034696` und § 71 `LST40034697` (seit
29. August 2025). Wortlaut der gerechneten Sätze:

* § 9 Abs 1: „Urlaube bis zu einem Monat erteilt die Präsidentin/der Präsident, Urlaube von mehr als einem Monat bis zu maximal
  drei Monaten beschließt der Landtag ohne Wechselrede.“
* § 30 Abs 1: „Diesem Ersuchen hat die Landesregierung binnen drei Monaten nach Beschlussfassung im Ausschuss nachzukommen.“ Abs 2:
  „eine Frist von mindestens einem Monat“.
* § 31 Abs 10: „Der Untersuchungsausschuss endet zwölf Monate nach dessen Konstituierung.“ Abs 11: „spätestens vier Monate vor
  Ablauf der Gesetzgebungsperiode“.
* § 33 Abs 1 Z 2: „dies von einem Mitglied des Ausschusses spätestens am dritten Werktag vor der Ausschusssitzung schriftlich
  verlangt wird und seit mehr als sechs Monaten eine Aussprache nicht stattgefunden hat“.
* § 40 Abs 6: „binnen fünf Werktagen einzuberufen, wenn wenigstens ein Fünftel seiner Mitglieder oder die Landesregierung es
  verlangt, ferner im Falle des Ausscheidens eines oder mehrerer Mitglieder der Landesregierung“.
* § 66 Abs 3: „innerhalb von zwei Monaten nach Einbringung der Anfrage schriftlich zu antworten“ (ebenso § 64 Abs 2).
* § 67 Abs 2: „spätestens binnen fünf Werktagen ab Veröffentlichung der Anfragebeantwortung“; Abs 3: „spätestens am dritten
  Werktag 12 Uhr vor der nächstfolgenden Landtagssitzung“.
* § 69 Abs 6: „bis spätestens 12 Uhr des dritten Werktages vor der Sitzung“.
* § 71 Abs 1: „bis spätestens 24 Stunden vor der Sitzung des Landtages, in der die Aktuelle Stunde abgehalten werden soll –
  Samstage, Sonntage und gesetzliche Feiertage nicht eingerechnet –“; Abs 4: „Sofern die Redezeit der Mitglieder der
  Landesregierung insgesamt 15 Minuten überschreitet, verlängert sich die Gesamtredezeit im Ausmaß der Überschreitung.“

## Geltungsbeginn

Jede Funktion mit einer Frist nimmt das auslösende Ereignis als Datum und antwortet `none`, wenn es vor dem Beginn der
modellierten Fassung liegt. Frühere Fassungen sind nicht gelesen.

## Lesarten

* **Frühjahr 2020:** Die Hemmung der Fristen durch die COVID-19-Gesetze betrifft Verfahren vor Behörden und Gerichten, nicht
  die Geschäftsbehandlung eines Landtages; sie ist hier nicht gerechnet (Lesart).
* **Werktage:** Die Geschäftsordnung sagt nicht, ob der Samstag ein Werktag ist. Wo beide Zählungen verschieden ausgehen, ist das
  Ergebnis `offen`.
* **Ende am Wochenende:** Bei Monatsfristen bis zum nächsten Werktag `offen`.
* **Aussprache und Einberufung:** Der dritte Werktag vor der Ausschusssitzung (§ 33) und die fünf Werktage des § 40 Abs 6
  lassen den Samstag offen.
* **Aktuelle Stunde (§ 71 Abs 4):** Der Text verlängert die „Gesamtredezeit“ um die Überschreitung; das Modell rechnet das als
  Dauer der Aktuellen Stunde (Lesart).
* **24 Stunden:** wie ein voller Diensttag zur Uhrzeit des Sitzungsbeginns gerechnet.

## Rechtsprechung

Keine gefunden: Die RIS-Suche nach dem Titel ‚Geschäftsordnung des Landtages Steiermark‘ beim VwGH, beim VfGH und bei den
Landesverwaltungsgerichten (Stand 31. Dezember 2026) ergab keinen Rechtssatz zu diesem Gesetz. Die Suche nach der Norm
‚GeoLT 2005‘ ergab beim VfGH einen Treffer (V103/05, 10. März 2006), dessen Rechtssatz einen Beschluss der Landesregierung
über Zulagen betrifft und die Geschäftsordnung nicht nennt, und beim VwGH keinen.

## Befunde

* **Samstag entscheidet (`besprechung_samstag_offen`):** Nach einer Veröffentlichung am Mittwoch, dem 25. März 2026, ist ein
  Verlangen am 1. April weder sicher rechtzeitig noch sicher verspätet.
* **Aktuelle Stunde (`aktuelle_stunde_dauer_mit_verlaengerung`):** Die Regierung verlängert sie erst ab der 16. Minute ihrer
  Redezeit (Auswertung der Definition).

## Nicht modelliert

* § 33 Abs 1 Z 1, Abs 2 und 3; § 40 Abs 1 bis 5; § 57 Abs 3 bis 7 (Redezeitentabelle) außer der Untergrenze von 15 Minuten je Klub; § 67 Abs 6; § 68 Abs 3; § 69 Abs 5, 7, 8;
  § 71 Abs 2, 3 und 5 und die Auswahl zwischen mehreren Verlangen.
* § 30 Abs 3 bis 5; § 31 Abs 1a bis 9; § 64 Abs 1.

## Nicht modellierte Stellen

@nicht-modelliert 20000230/p31/abs1a: Bestellung und Stellung des Rechtsbeistandes.
@nicht-modelliert 20000230/p31/abs1b: Konstituierung „unverzüglich“ und Vorsitz.
@nicht-modelliert 20000230/p31/abs2: Mitwirkungspflicht von Behörden und Rechtsträgern.
@nicht-modelliert 20000230/p31/abs3: Rechtshilfe von Gerichten und Behörden.
@nicht-modelliert 20000230/p31/abs4: Beweisverfahren.
@nicht-modelliert 20000230/p31/abs6: Öffentlichkeit bei Vernehmungen.
@nicht-modelliert 20000230/p31/abs7: Vertraulichkeit von Sitzungen.
@nicht-modelliert 20000230/p31/abs8: Verfahrensordnung.
@nicht-modelliert 20000230/p31/abs9: Behandlung des Berichts.
@nicht-modelliert 20000230/p40/abs1: Vorschläge für die Tagesordnung.
@nicht-modelliert 20000230/p40/abs2: Verkündung der nächsten Sitzung und Einwendungen.
@nicht-modelliert 20000230/p40/abs3: Wahlen auf die Tagesordnung.
@nicht-modelliert 20000230/p40/abs4: Festlegung nach Vertagung.
@nicht-modelliert 20000230/p40/abs5: Zeitpunkt der Einwendungen („sogleich“).
@nicht-modelliert 20000230/p57/abs5: Ermessen des Präsidenten über die Gesamtredezeit.
@nicht-modelliert 20000230/p57/abs6: Tagesordnungspunkte ohne Redezeitbeschränkung.
@nicht-modelliert 20000230/p57/abs7: Wortmeldung zur Verlesung des Antragstextes.
@nicht-modelliert 20000230/p64/abs1: Fragerecht an Präsidenten und Obleute; Frist in Abs 2.
@nicht-modelliert 20000230/p67/abs6: Antrag auf Kenntnisnahme.
@nicht-modelliert 20000230/p68/abs3: Entschließungsanträge in der Wechselrede.
@nicht-modelliert 20000230/p69/abs3: eine Frage, nicht geteilt; rechnet `befragungZulaessig`.
@nicht-modelliert 20000230/p69/abs5: Rückzug bis zum Aufruf.
@nicht-modelliert 20000230/p69/abs7: Reihung nach Einlangen.
@nicht-modelliert 20000230/p69/abs8: mündliche Wiederholung der Frage.
@nicht-modelliert 20000230/p71/abs2: Übermittlung an die Regierungsmitglieder.
@nicht-modelliert 20000230/p71/abs3: Zweck der Aktuellen Stunde.

@nicht-modelliert 20000230/p30@LST40027897/abs3: Einladung von Auskunftspersonen nach Ermessen.
@nicht-modelliert 20000230/p30@LST40027897/abs3a: Videozuschaltung nach Beschluss des Ausschusses; Aufzeichnungsverbot und Vertraulichkeit.
@nicht-modelliert 20000230/p30@LST40027897/abs4: wer einlädt.
@nicht-modelliert 20000230/p30@LST40027897/abs5: Kostenersatz der Sachverständigen ohne Betrag.
@nicht-modelliert 20000230/p33@LST40027900/abs3: Schluss der Aussprache nach Ermessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: GeoLT Steiermark §§ 9, 30, 31, 33, 40, 57, 64, 66, 67, 68, 69, 71: Anfragen, Besprechung, Befragung, Aktuelle Stunde | `antwortRechtzeitig`, `besprechungRechtzeitig`, `befragungEingebracht`, `besprechung_samstag_offen`

namespace AustrianLawLean.StmkLTGO.Anfragen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Landtag.Fristen

/-! ## Schriftliche Anfragen (§§ 64, 66) -/

/-- Beginn der Fassungen der §§ 64 und 66. -/
def giltAb2005 : Datum := ⟨2005, 10, 25⟩

/-- § 66 Abs 1: mit dem Fragesteller wenigstens zwei Unterschriften.
    @key 20000230/p66/abs1 -/
def anfrageFoermlich (unterschriften : Nat) : Bool := decide (2 ≤ unterschriften)

/-- §§ 64 Abs 2 und 66 Abs 3: Kam die schriftliche Antwort am `eingang` innerhalb von zwei Monaten nach der Einbringung?
    @key 20000230/p64/abs2
    @key 20000230/p66/abs3 -/
def antwortRechtzeitig (eingebracht eingang : Datum) : Option Wertung :=
  if giltAb2005.le eingebracht then some (rechtzeitig (eingebracht.plusMonate 2).toTag eingang.toTag) else none

/-- § 66 Abs 2 (der Satz danach entfaltet nur diese Definition): Rückzug nur bis zum Einlangen der Beantwortung.
    @key 20000230/p66/abs2 -/
def ruecknahmeMoeglich (antwortEingelangt : Bool) : Bool := !antwortEingelangt

theorem ruecknahme_nur_bis_zur_antwort : ruecknahmeMoeglich true = false ∧ ruecknahmeMoeglich false = true := by decide

/-! ## Besprechung der Antwort (§ 67) -/

/-- Beginn der Fassung des § 67. -/
def giltAb67 : Datum := ⟨2021, 5, 26⟩

/-- Zwischen einer früheren und einer späteren Lesart des letzten Tages: davor `ja`, danach `nein`, dazwischen `offen`. -/
def zwischen (streng weit tag : Tag) : Wertung := if tag ≤ streng then .ja else if tag ≤ weit then .offen else .nein

/-- § 67 Abs 2: binnen fünf Werktagen ab der Veröffentlichung der Antwort; streng zählt der Samstag, weit nicht.
    @key 20000230/p67/abs2 -/
def besprechungRechtzeitig (veroeffentlicht verlangt : Datum) : Option Wertung :=
  if giltAb67.le veroeffentlicht then
    some (zwischen (werktagNachMitSamstag 5 veroeffentlicht.toTag) (werktagNach 5 veroeffentlicht.toTag) verlangt.toTag)
  else none

/-- Bis 12:00 Uhr des dritten Werktages vor `sitzung`. -/
def dritterWerktagVorher (sitzung tag : Datum) (minute : Nat) : Wertung :=
  let streng := werktagVor 3 sitzung.toTag
  let weit := werktagVorMitSamstag 3 sitzung.toTag
  if decide (tag.toTag < streng) || (tag.toTag == streng && decide (minute ≤ 720)) then .ja
  else if decide (tag.toTag < weit) || (tag.toTag == weit && decide (minute ≤ 720)) then .offen
  else .nein

/-- § 67 Abs 3: Wird das Verlangen schon zu Beginn der nächstfolgenden Sitzung behandelt (`ja`) oder erst zu Beginn der
    darauffolgenden (`nein`)?
    @key 20000230/p67/abs3 -/
def inNaechsterSitzung (sitzung tag : Datum) (minute : Nat) : Option Wertung :=
  if giltAb67.le sitzung then some (dritterWerktagVorher sitzung tag minute) else none

/-- § 67 Abs 4: höchstens zwei Verlangen je Abgeordneter und Sitzung.
    @key 20000230/p67/abs4 -/
def besprechungUnterstuetzbar (schon : Nat) : Bool := decide (schon < 2)

/-- § 67 Abs 5: Redezeiten in Minuten: Eröffnung zehn, je Klub fünf, Regierung zehn.
    @key 20000230/p67/abs5 -/
def besprechungEroeffnung : Nat := 10
def besprechungJeKlub : Nat := 5
def besprechungRegierung : Nat := 10

/-! ## Dringliche Anfrage (§ 68) und Befragung (§ 69) -/

/-- § 68 Abs 1: von mindestens zwei Abgeordneten vor Beginn der Sitzung eingebracht.
    @key 20000230/p68/abs1 -/
def dringlicheZulaessig (abgeordnete : Nat) (vorSitzungsbeginn : Bool) : Bool :=
  decide (2 ≤ abgeordnete) && vorSitzungsbeginn

/-- § 68 Abs 2: Die Behandlung muss spätestens um 16 Uhr (Minute 960) beginnen.
    @key 20000230/p68/abs2 -/
def behandlungsbeginnRechtzeitig (minute : Nat) : Bool := decide (minute ≤ 960)

/-- § 68 Abs 4 und 5: höchstens zwei dringliche Anfragen je Abgeordneter und Sitzung; 20 Minuten Begründung, 30 Antwort.
    @key 20000230/p68/abs4
    @key 20000230/p68/abs5 -/
def weitereDringliche (schon : Nat) : Bool := decide (schon < 2)
def dringlicheBegruendung : Nat := 20
def dringlicheBeantwortung : Nat := 30

/-- § 69 Abs 1: nicht in Sondersitzungen, je Klub eine Anfrage je Sitzung; Abs 3: nur eine Frage, nicht geteilt.
    @key 20000230/p69/abs1 -/
def befragungZulaessig (sondersitzung : Bool) (schonVomKlub fragen : Nat) : Bool :=
  !sondersitzung && schonVomKlub == 0 && decide (fragen ≤ 1)

/-- § 69 Abs 6: Einbringung bis 12 Uhr des dritten Werktages vor der Sitzung.
    @key 20000230/p69/abs6 -/
def befragungEingebracht (sitzung tag : Datum) (minute : Nat) : Option Wertung :=
  if (⟨2025, 8, 29⟩ : Datum).le sitzung then some (dritterWerktagVorher sitzung tag minute) else none

/-- § 69 Abs 1 und 2: Minuten für Begründung und Antwort.
    @key 20000230/p69/abs1
    @key 20000230/p69/abs2 -/
def befragungBegruendung : Nat := 2
def befragungAntwort : Nat := 5

/-- Beginn der Fassungen der §§ 30 und 31. -/
def giltAb2021 : Datum := ⟨2021, 5, 26⟩

/-! ## Aussprache im Ausschuss und Einberufung (§§ 33, 40) -/

/-- § 33 Abs 1 Z 2: Die Obleute müssen die Aussprache auf die Tagesordnung setzen, wenn ein Mitglied es „spätestens am dritten
    Werktag vor der Ausschusssitzung“ schriftlich verlangt und seit mehr als sechs Monaten keine stattgefunden hat
    (`seitMehrAlsSechsMonaten`). Ob der Samstag zählt, ist offen. Angenommen ist, dass ein Mitglied des Ausschusses schriftlich
    verlangt; beides prüft die Funktion nicht. `nein` heißt nur: keine Pflicht nach Z 2. Die Pflicht nach Z 1 (Beschluss des
    Ausschusses) bleibt davon unberührt.
    @key 20000230/p33@LST40027900/abs1 -/
def ausspracheAufVerlangen (seitMehrAlsSechsMonaten : Bool) (sitzung verlangt : Datum) : Option Wertung :=
  if giltAb2021.le sitzung then
    some (Wertung.und (Wertung.ofBool seitMehrAlsSechsMonaten)
      (zwischen (werktagVor 3 sitzung.toTag) (werktagVorMitSamstag 3 sitzung.toTag) verlangt.toTag))
  else none

/-- § 40 Abs 6: Auf Verlangen eines Fünftels der Mitglieder oder der Landesregierung ist der Landtag „binnen fünf Werktagen
    einzuberufen“; `einberufen` ist der Tag der Einberufung. Angenommen ist, dass das Verlangen vom Fünftel oder von der
    Landesregierung stammt. Dieselbe Frist gilt „ferner im Falle des Ausscheidens eines oder mehrerer Mitglieder der
    Landesregierung“; dann ist `verlangt` der Tag des Ausscheidens (Lesart: die Frist läuft ab diesem Tag).
    @key 20000230/p40/abs6 -/
def einberufungRechtzeitig (verlangt einberufen : Datum) : Option Wertung :=
  if (⟨2018, 2, 1⟩ : Datum).le verlangt then
    some (zwischen (werktagNachMitSamstag 5 verlangt.toTag) (werktagNach 5 verlangt.toTag) einberufen.toTag)
  else none

example : ausspracheAufVerlangen true ⟨2026, 3, 24⟩ ⟨2026, 3, 19⟩ = some .ja ∧
    ausspracheAufVerlangen true ⟨2026, 3, 24⟩ ⟨2026, 3, 20⟩ = some .offen ∧
    ausspracheAufVerlangen true ⟨2026, 3, 24⟩ ⟨2026, 3, 23⟩ = some .nein ∧
    ausspracheAufVerlangen false ⟨2026, 3, 24⟩ ⟨2026, 3, 19⟩ = some .nein := by decide +kernel
example : einberufungRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 3, 31⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 4, 1⟩ = some .offen ∧
    einberufungRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 4, 2⟩ = some .nein := by decide +kernel

/-! ## Aktuelle Stunde (§ 71) -/

/-- § 71 Abs 1: nicht in Sondersitzungen, unterfertigt von zwei Abgeordneten des Klubs, je Klub einmal je ordentlicher Tagung.
    @key 20000230/p71/abs1 -/
def aktuelleStundeZulaessig (sondersitzung : Bool) (unterschriftenDesKlubs schonInTagung : Nat) : Bool :=
  !sondersitzung && decide (2 ≤ unterschriftenDesKlubs) && schonInTagung == 0

/-- § 71 Abs 1: spätestens 24 Stunden vor der Sitzung, Samstage, Sonntage und Feiertage nicht eingerechnet.
    @key 20000230/p71/abs1 -/
def aktuelleStundeRechtzeitig (sitzung : Datum) (beginn : Nat) (tag : Datum) (minute : Nat) : Option Bool :=
  if (⟨2025, 8, 29⟩ : Datum).le sitzung && !arbeitsfrei sitzung.toTag then
    let letzter := werktagVor 1 sitzung.toTag
    some (decide (tag.toTag < letzter) || (tag.toTag == letzter && decide (minute ≤ beginn)))
  else none

/-- § 71 Abs 4: 60 Minuten, dazu 30, wenn der Präsident verlängert, dazu die Regierungsredezeit über 15 Minuten.
    @key 20000230/p71/abs4 -/
def aktuelleStundeDauer (verlaengert : Bool) (regierung : Nat) : Nat :=
  60 + (if verlaengert then 30 else 0) + (regierung - 15)

/-- Auswertung der Definition `aktuelleStundeDauer` an drei Werten. -/
theorem aktuelle_stunde_dauer_mit_verlaengerung :
    aktuelleStundeDauer false 15 = 60 ∧ aktuelleStundeDauer false 16 = 61 ∧ aktuelleStundeDauer true 25 = 100 := by decide

theorem aktuelle_stunde_verlaengert_nie_kuerzer (v : Bool) (r : Nat) : 60 ≤ aktuelleStundeDauer v r := by
  unfold aktuelleStundeDauer; omega

/-! ## Urlaub, Ausschüsse, Untersuchungsausschuss, Redezeit (§§ 9, 30, 31, 57) -/

/-- Wer über den Urlaub eines Abgeordneten entscheidet (§ 9 Abs 1).
    @key 20000230/p9@LST40020252/abs1 -/
inductive Urlaubsorgan where
  | praesident
  | landtag
  deriving DecidableEq, Repr

/-- § 9 Abs 1: bis zu einem Monat der Präsident, darüber bis drei Monate der Landtag, mehr ist nicht vorgesehen (`none`).
    `beginn` und `ende` sind der erste und der letzte Tag.
    @key 20000230/p9@LST40020252/abs1 -/
def urlaubsorgan (beginn ende : Datum) : Option Urlaubsorgan :=
  if (⟨2016, 8, 19⟩ : Datum).le beginn && beginn.le ende then
    if ende.toTag < (beginn.plusMonate 1).toTag then some .praesident
    else if ende.toTag < (beginn.plusMonate 3).toTag then some .landtag
    else none
  else none

/-- § 30 Abs 1: Die Landesregierung kommt binnen drei Monaten nach dem Ausschussbeschluss nach (Stellungnahme oder
    Zwischenbericht).
    @key 20000230/p30@LST40027897/abs1 -/
def regierungsantwortRechtzeitig (beschluss eingang : Datum) : Option Wertung :=
  if giltAb2021.le beschluss then some (rechtzeitig (beschluss.plusMonate 3).toTag eingang.toTag) else none

/-- § 30 Abs 2: Die dem Landesrechnungshof gesetzte Frist beträgt mindestens einen Monat.
    @key 20000230/p30@LST40027897/abs2 -/
def rechnungshofFristAusreichend (ersuchen fristende : Datum) : Option Bool :=
  if giltAb2021.le ersuchen then some (decide ((ersuchen.plusMonate 1).toTag ≤ fristende.toTag)) else none

/-- § 31 Abs 10: Ende des Untersuchungsausschusses: zwölf Monate nach der Konstituierung, mit der Verlängerung 15. Vorzeitig
    beendet wird er durch Antrag; dafür gibt es hier keinen Tag. Die Verlängerung um drei Monate setzt am Ende nach zwölf
    Monaten an.
    @key 20000230/p31/abs10 -/
def untersuchungsausschussEnde (konstituiert : Datum) (verlaengert : Bool) : Option Datum :=
  if giltAb2021.le konstituiert then
    some (if verlaengert then (konstituiert.plusMonate 12).plusMonate 3 else konstituiert.plusMonate 12)
  else none

/-- § 31 Abs 11 Satz 1: Bericht spätestens vier Monate vor Ablauf der Gesetzgebungsperiode.
    @key 20000230/p31/abs11 -/
def berichtRechtzeitig (vorzeitigAufgeloest : Bool) (periodenende bericht : Datum) : Option Wertung :=
  if giltAb2021.le bericht && !vorzeitigAufgeloest then some (monateVorher periodenende 4 bericht) else none

/-- § 31 Abs 11 Satz 2: Bei vorzeitiger Auflösung muss der Landtag den Bericht spätestens eine Woche nach der Sitzung mit dem
    Auflösungsbeschluss behandeln können; `behandlungsTag` ist der Tag, an dem er das nach dem Einlangen des Berichtes kann.
    @key 20000230/p31/abs11 -/
def berichtBeiAufloesungRechtzeitig (aufloesungsSitzung behandlungsTag : Datum) : Option Wertung :=
  if giltAb2021.le aufloesungsSitzung then some (rechtzeitig (aufloesungsSitzung.toTag + 7) behandlungsTag.toTag) else none

/-- § 57 Abs 1 und 2: höchstens zehn Minuten je Wortmeldung, für die Generalrede zum Landesbudget je Klub 30.
    @key 20000230/p57/abs1
    @key 20000230/p57/abs2 -/
def redezeitHoechstens (generalredeBudget : Bool) : Nat := if generalredeBudget then 30 else 10

/-- § 57 Abs 3: Die Gesamtredezeit eines Klubs darf je Sitzung 15 Minuten nicht unterschreiten.
    @key 20000230/p57/abs3 -/
def tabelleZulaessigFuerKlub (minuten : Nat) : Bool := decide (15 ≤ minuten)

/-! ## Beispiele -/

-- Zwei Monate nach dem 2. März 2026 ist Samstag, der 2. Mai.
example : antwortRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some .ja ∧
    antwortRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    antwortRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    antwortRechtzeitig ⟨2005, 10, 24⟩ ⟨2005, 11, 24⟩ = none := by decide +kernel

-- Veröffentlicht am Mittwoch, 25. März 2026: mit Samstag bis 31. März, ohne bis 1. April.
theorem besprechung_samstag_offen :
    besprechungRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 3, 31⟩ = some .ja ∧
    besprechungRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 4, 1⟩ = some .offen ∧
    besprechungRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 4, 2⟩ = some .nein := by decide +kernel

-- Sitzung am Dienstag, 24. März 2026: ohne Samstag ist es der Donnerstag, 19. März, mit Samstag der 20. März.
example : inNaechsterSitzung ⟨2026, 3, 24⟩ ⟨2026, 3, 19⟩ 720 = some .ja ∧
    inNaechsterSitzung ⟨2026, 3, 24⟩ ⟨2026, 3, 20⟩ 720 = some .offen ∧
    inNaechsterSitzung ⟨2026, 3, 24⟩ ⟨2026, 3, 20⟩ 721 = some .nein := by decide +kernel
example : befragungEingebracht ⟨2026, 3, 24⟩ ⟨2026, 3, 19⟩ 720 = some .ja ∧
    befragungEingebracht ⟨2026, 3, 24⟩ ⟨2026, 3, 23⟩ 0 = some .nein ∧
    befragungEingebracht ⟨2025, 8, 28⟩ ⟨2025, 8, 20⟩ 0 = none := by decide +kernel
example : befragungZulaessig false 0 1 = true ∧ befragungZulaessig true 0 1 = false ∧
    befragungZulaessig false 1 1 = false ∧ befragungZulaessig false 0 2 = false := by decide
example : dringlicheZulaessig 2 true = true ∧ dringlicheZulaessig 1 true = false ∧ dringlicheZulaessig 3 false = false := by decide
example : behandlungsbeginnRechtzeitig 960 = true ∧ behandlungsbeginnRechtzeitig 961 = false ∧
    weitereDringliche 1 = true ∧ weitereDringliche 2 = false := by decide
example : besprechungUnterstuetzbar 1 = true ∧ besprechungUnterstuetzbar 2 = false ∧ anfrageFoermlich 2 = true ∧
    anfrageFoermlich 1 = false := by decide
example : besprechungEroeffnung = 10 ∧ besprechungJeKlub = 5 ∧ besprechungRegierung = 10 ∧ dringlicheBegruendung = 20 ∧
    dringlicheBeantwortung = 30 ∧ befragungBegruendung = 2 ∧ befragungAntwort = 5 := by decide
example : aktuelleStundeZulaessig false 2 0 = true ∧ aktuelleStundeZulaessig true 2 0 = false ∧
    aktuelleStundeZulaessig false 1 0 = false ∧ aktuelleStundeZulaessig false 2 1 = false := by decide
-- Sitzung am Dienstag, 24. März 2026, 10 Uhr: Verlangen bis Montag 10 Uhr.
example : aktuelleStundeRechtzeitig ⟨2026, 3, 24⟩ 600 ⟨2026, 3, 23⟩ 600 = some true ∧
    aktuelleStundeRechtzeitig ⟨2026, 3, 24⟩ 600 ⟨2026, 3, 23⟩ 601 = some false := by decide +kernel
example : 60 ≤ aktuelleStundeDauer false 0 := aktuelle_stunde_verlaengert_nie_kuerzer false 0
example : urlaubsorgan ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = some .praesident ∧
    urlaubsorgan ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = some .landtag ∧
    urlaubsorgan ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = some .landtag ∧
    urlaubsorgan ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = none := by decide +kernel
example : regierungsantwortRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    regierungsantwortRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide +kernel
example : rechnungshofFristAusreichend ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some true ∧
    rechnungshofFristAusreichend ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ = some false := by decide +kernel
example : untersuchungsausschussEnde ⟨2026, 3, 2⟩ false = some ⟨2027, 3, 2⟩ ∧
    untersuchungsausschussEnde ⟨2026, 3, 2⟩ true = some ⟨2027, 6, 2⟩ ∧
    untersuchungsausschussEnde ⟨2028, 2, 29⟩ true = some ⟨2029, 5, 28⟩ := by decide +kernel
example : berichtRechtzeitig false ⟨2029, 11, 24⟩ ⟨2029, 7, 24⟩ = some .ja ∧
    berichtRechtzeitig false ⟨2029, 11, 24⟩ ⟨2029, 7, 25⟩ = some .nein ∧
    berichtRechtzeitig false ⟨2029, 6, 30⟩ ⟨2029, 2, 28⟩ = some .ja ∧
    berichtRechtzeitig true ⟨2029, 11, 24⟩ ⟨2029, 7, 24⟩ = none := by decide +kernel
example : berichtBeiAufloesungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    berichtBeiAufloesungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 11⟩ = some .nein := by decide +kernel
example : redezeitHoechstens true = 30 ∧ redezeitHoechstens false = 10 ∧ tabelleZulaessigFuerKlub 15 = true ∧
    tabelleZulaessigFuerKlub 14 = false := by decide

/-! ## Weitere Zahlen und Ja-Nein-Regeln -/

/-- § 31 Abs 1: Ein Untersuchungsausschuss ist auf schriftlichen Antrag eines Drittels der Mitglieder einzusetzen.
    @key 20000230/p31/abs1 -/
def untersuchungsausschussEinzusetzen (antragsteller mitglieder : Nat) : Bool := decide (0 < mitglieder ∧ mitglieder ≤ 3 * antragsteller)

/-- § 31 Abs 5: Falsche Beweisaussagen und Beweismittelfälschung vor dem Untersuchungsausschuss sind wie vor Gericht strafbar.
    @key 20000230/p31/abs5 -/
def aussageWieVorGericht (vorUntersuchungsausschuss : Bool) : Wertung := if vorUntersuchungsausschuss then .ja else .offen

/-- § 57 Abs 4: Der Vorschlag der Präsidialkonferenz hat sich an einer Mehrheit zu orientieren, deren Klubobleute zumindest zwei
    Drittel der Mehrheitsverhältnisse abbilden.
    @key 20000230/p57/abs4 -/
def redezeitVorschlagAnzustreben (vertreteneStimmen allerStimmen : Nat) : Bool :=
  decide (0 < allerStimmen ∧ 2 * allerStimmen ≤ 3 * vertreteneStimmen)

/-- § 67 Abs 1: Jede und jeder Abgeordnete kann die Besprechung der Anfragebeantwortung verlangen.
    @key 20000230/p67/abs1 -/
def besprechungVerlangbar (abgeordnet : Bool) : Bool := abgeordnet

/-- § 69 Abs 4: höchstens eine Zusatzfrage, im unmittelbaren Zusammenhang mit der Hauptfrage.
    @key 20000230/p69/abs4 -/
def zusatzfrageZulaessig (schonGestellt : Nat) (zusammenhang : Bool) : Bool := schonGestellt == 0 && zusammenhang

/-- § 71 Abs 5: Sind mehrere Regierungsmitglieder bezeichnet, hat jedes höchstens fünf Minuten für die Stellungnahme.
    @key 20000230/p71/abs5 -/
def stellungnahmeMinutenJeMitglied (mehrereBezeichnet : Bool) : Option Nat := if mehrereBezeichnet then some 5 else none

example : untersuchungsausschussEinzusetzen 16 48 = true ∧ untersuchungsausschussEinzusetzen 15 48 = false ∧
    untersuchungsausschussEinzusetzen 0 0 = false ∧ aussageWieVorGericht true = .ja ∧ aussageWieVorGericht false = .offen ∧
    redezeitVorschlagAnzustreben 32 48 = true ∧ redezeitVorschlagAnzustreben 31 48 = false ∧ redezeitVorschlagAnzustreben 0 0 = false ∧
    besprechungVerlangbar true = true ∧ besprechungVerlangbar false = false ∧ zusatzfrageZulaessig 0 true = true ∧
    zusatzfrageZulaessig 1 true = false ∧ zusatzfrageZulaessig 0 false = false ∧ stellungnahmeMinutenJeMitglied true = some 5 ∧
    stellungnahmeMinutenJeMitglied false = none := by decide

/-- § 9 Abs 2: Ohne Urlaub entschuldigt nur eine Krankheit die Abwesenheit.
    @key 20000230/p9@LST40020252/abs2 -/
def abwesenheitEntschuldigt (urlaubErteilt krank : Bool) : Bool := urlaubErteilt || krank

/-- § 33 Abs 2: In der Aussprache sind nur Anträge zur Geschäftsbehandlung zulässig.
    @key 20000230/p33@LST40027900/abs2 -/
def antragInAusspracheZulaessig (zurGeschaeftsbehandlung : Bool) : Bool := zurGeschaeftsbehandlung

example : abwesenheitEntschuldigt false true = true ∧ abwesenheitEntschuldigt true false = true ∧
    abwesenheitEntschuldigt false false = false ∧ antragInAusspracheZulaessig true = true ∧
    antragInAusspracheZulaessig false = false := by decide

/-- **Satz (Ränder):** Bei einem einzigen Mitglied oder einer einzigen Stimme wird gerechnet. -/
theorem stmk_ltgo_raender :
    untersuchungsausschussEinzusetzen 1 1 = true ∧ redezeitVorschlagAnzustreben 1 1 = true := by
  decide

end AustrianLawLean.StmkLTGO.Anfragen
