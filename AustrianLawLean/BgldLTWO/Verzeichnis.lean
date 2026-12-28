import AustrianLawLean.Wahlen.Stichzeit

/-!
# Burgenländische Landtagswahlordnung 1995: Ausschreibung, Wählerverzeichnis, Berichtigung (§§ 1, 21, 25 bis 29, 88 LTWO)

Fassung: RIS, Fassung vom 28. Dezember 2026, CC BY 4.0. Landtagswahlordnung 1995 (Gesetzesnummer `10000427`). Dokumentnummern:
§ 1 `LBG12005800`, § 21 `LBG40026884`, § 25 `LBG40026887`, § 26 `LBG40026888`, § 27 `LBG40028396`, § 28 `LBG40026890`,
§ 29 `LBG40024377`, § 88 `LBG40024405`.

Zitate:
* **§ 1 Abs 3 Z 1 LTWO:** „den Wahltag; dieser ist auf einen Sonntag oder anderen öffentlichen Ruhetag festzusetzen“
* **§ 1 Abs 3 Z 2 LTWO:** „den Stichtag; dieser darf nicht vor dem Tag der Wahlausschreibung liegen.“
* **§ 21 Abs 2 LTWO:** „Fällt das Ende des Ausschlusses vom Wahlrecht in die Zeit nach dem Stichtag, so kann bis zum Ende des
  Einsichtszeitraumes (§ 25 Abs. 1) die Aufnahme in das Wählerverzeichnis begehrt werden.“
* **§ 25 Abs 1 LTWO:** „Am 14. Tag nach dem Stichtag hat die Gemeinde das Wählerverzeichnis in einem allgemein zugänglichen Amtsraum durch
  einen Zeitraum von zehn Tagen während der Amtsstunden zur allgemeinen Einsichtnahme aufzulegen.“
* **§ 26 Abs 2 LTWO:** „Die Antragsteller haben dieses Verlangen bei der Gemeinde spätestens am achten Tag nach dem Stichtag zu stellen.“
* **§ 27 Abs 1 LTWO:** „Innerhalb der Einsichtsfrist (§ 25 Abs. 1) kann jede Person, die die österreichische Staatsbürgerschaft besitzt, die
  entweder im Wählerverzeichnis eingetragen ist oder für sich das Wahlrecht in der Gemeinde in Anspruch nimmt, […] einen Antrag auf
  Berichtigung des Wählerverzeichnisses einbringen.“
* **§ 27 Abs 4 LTWO:** „Einwendungen können nur berücksichtigt werden, wenn sie binnen vier Tagen nach Zustellung der Verständigung beim
  Gemeindeamt (Magistrat) einlangen oder vorgebracht werden.“
* **§ 28 Abs 1 LTWO:** „Über Berichtigungsanträge hat die Gemeindewahlbehörde binnen sechs Tagen nach Ende der Einsichtsfrist (§ 25 Abs. 1)
  mit Bescheid zu entscheiden.“
* **§ 29 Abs 1 LTWO:** „Gegen die Entscheidung der Gemeindewahlbehörde kann der Antragsteller oder der von der Entscheidung Betroffene binnen
  zwei Tagen nach Zustellung der Entscheidung schriftlich eine Beschwerde an das Landesverwaltungsgericht erheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die verwendeten Fassungen der §§ 21, 25, 26, 28 gelten seit dem 3. September 2024 (`giltAb`; LGBl. Nr. 53/2024, § 96 Abs 8); § 27 gilt
in dieser Fassung seit 1. September 2025, geändert hat LGBl. Nr. 58/2025 nach § 96 Abs 10 nur Abs 5, den das Modell nicht verwendet.
Für eine Wahlausschreibung davor antworten die Funktionen mit Ausschreibungsdatum `offen`; die reinen Tagesrechnungen (`auflageBeginn`,
`auflageEnde`, `entscheidungsfristEnde`) und `antragsberechtigt` haben kein Datum der Ausschreibung. § 1 gilt in dieser Fassung seit 26.
Jänner 1996 (`ausschreibungZulaessig`). Frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen des RIS: VfGH und VwGH zu § 27 und § 88 der Burgenländischen Landtagswahlordnung
1995, VfGH auch zu § 25: kein Treffer. Das sagt nur, dass diese Abfragen
nichts ergaben, nicht, dass es keine Entscheidung gibt.

Die Volltextsuche beim VfGH zur Landtagswahl im Burgenland nennt **VfGH 17. 6. 2025, WIV1/2025** (ECLI:AT:VFGH:2025:WIV1.2025; Anfechtung
nach Art 141 Abs 1 lit i und j B-VG, gestützt auf § 29 LTWO 1995, zu einem Berichtigungsantrag zur Wahl am 19. Jänner 2025): »Eine auf Art141
B-VG gestützte Anfechtung ist rechtzeitig, wenn sie innerhalb der in §67 Abs4 iVm §68 Abs1 VfGG festgelegten (vierwöchigen) Anfechtungsfrist
eingebracht wird«. Nach dem Erkenntnis des Landesverwaltungsgerichts steht also noch der VfGH binnen vier Wochen offen; auch die Person, die
den Berichtigungsantrag gestellt hat, darf anfechten. In der Sache wurde nicht stattgegeben. Diesen Rechtsweg rechnet das Modul nicht.

## Befunde

* **Ob der erste Auflagetag mitzählt, ist offen (`auflage_beispiel`):** Die Auflage beginnt am 14. Tag nach dem Stichtag und dauert zehn
  Tage. Zählt der erste Tag mit, endet sie am 23. Tag nach dem Stichtag, sonst am 24.; dazwischen antwortet das Modell `offen`.
* **§ 88 Abs 1 verlegt ein Fristende nie vor den rechnerischen Tag (`frist_nie_frueher`).**

## Annahmen (Lesarten)

(1) „durch einen Zeitraum von zehn Tagen“: siehe Befunde. (2) Tagesfristen nach dem Ereignis zählen den Tag des Ereignisses nicht mit (§ 88
Abs 2 LTWO, § 32 Abs 1 AVG). (3) Am letzten Tag kommt es auf die Amtsstunden an (§ 25 Abs 1); diese sind nicht erfasst. (4) Ob ein Tag ein
öffentlicher Ruhetag ist, ist Eingabe.

## Nicht modelliert

Die Anlegung und Form der Verzeichnisse (§ 23), der Eintragungsort (§ 24, siehe `BgldLTWO.Wahlrecht`), die Kundmachung (§ 25 Abs 2),
Änderungen während der Auflage (§ 25 Abs 3), die Ausfolgung an Parteien außer der Frist (§ 26), die Belege (§ 27 Abs 3), die Verständigung des Betroffenen (§ 27 Abs 4 Satz 1), Stellungnahme und Verfahren vor dem Gericht (§ 29
Abs 2 und 3), die
Richtigstellung und der Abschluss (§§ 30, 31), die Entscheidung des Gerichts in der Sache, die Anfechtung beim VfGH (Art 141 B-VG, vier
Wochen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 21, 25 bis 29, 88 LTWO Burgenland: Stichtag, Auflage des Wählerverzeichnisses, Berichtigung, Beschwerde | `auflage_beispiel`, `antragsberechtigt_gdw`

namespace AustrianLawLean.BgldLTWO.Verzeichnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Wahlen.Stichzeit

/-- Beginn der verwendeten Fassungen (LGBl. Nr. 53/2024). -/
def giltAb : Datum := ⟨2024, 9, 3⟩

/-- Eine Wertung, die für Ausschreibungen vor `giltAb` offen ist. -/
def abGiltAb (ausschreibung : Datum) (w : Wertung) : Wertung :=
  if Datum.lt ausschreibung giltAb then .offen else w

/-- § 1 Abs 3, nur Wahltag und Stichtag (die übrigen Angaben der Ausschreibung sind nicht geprüft): Wahltag auf Sonntag oder öffentlichem
    Ruhetag, Stichtag nicht vor der Wahlausschreibung und vor dem Wahltag. -/
def ausschreibungZulaessig (ausschreibung stichtag wahltag : Datum) (andererRuhetag : Bool) : Wertung :=
  if Datum.lt ausschreibung ⟨1996, 1, 26⟩ then .offen
  else ofBool ((decide (Datum.wochentag wahltag = 6) || andererRuhetag) && Datum.le ausschreibung stichtag && Datum.lt stichtag wahltag)

/-- § 25 Abs 1: erster Tag der Auflage (14. Tag nach dem Stichtag, Tageszahl). -/
def auflageBeginn (stichtag : Nat) : Nat := stichtag + 14

/-- § 25 Abs 1 mit § 88 Abs 1: Ende der Einsichtsfrist. Ob der erste Tag zu den zehn Tagen zählt, ist offen (23. oder 24. Tag nach dem
    Stichtag); das Ende rückt von einem freien Tag auf den nächsten Werktag. -/
def auflageEnde (stichtag : Nat) : Fristende.Ende :=
  Fristende.Ende.aus (werktag (stichtag + 23)) (werktag (stichtag + 24))

/-- § 27 Abs 1: Berechtigt zum Berichtigungsantrag ist, wer österreichische Staatsbürgerin oder Staatsbürger ist und im Verzeichnis
    eingetragen ist oder für sich das Wahlrecht in der Gemeinde in Anspruch nimmt. -/
def antragsberechtigt (oesterreich eingetragen beansprucht : Bool) : Bool :=
  oesterreich && (eingetragen || beansprucht)

/-- § 27 Abs 1 und 2: Berichtigungsantrag innerhalb der Einsichtsfrist (vom ersten Auflagetag bis zum Ende). -/
def berichtigungRechtzeitig (ausschreibung : Datum) (stichtag eingang : Nat) : Wertung :=
  abGiltAb ausschreibung
    (if eingang < auflageBeginn stichtag then .nein else (auflageEnde stichtag).rechtzeitig eingang)

/-- § 21 Abs 2 Satz 2: Aufnahme begehren kann, wessen Ausschluss erst nach dem Stichtag endet, bis zum Ende der Einsichtsfrist.
    Ob das schon vor dem Ende des Ausschlusses geht, sagt der Text nicht (`offen`). -/
def aufnahmeNachAusschluss (ausschreibung : Datum) (stichtag ausschlussEnde eingang : Nat) : Wertung :=
  abGiltAb ausschreibung
    (if ausschlussEnde ≤ stichtag then .offen
     else ((auflageEnde stichtag).rechtzeitig eingang).und (if ausschlussEnde ≤ eingang then .ja else .offen))

/-- § 26 Abs 2: Verlangen nach Ausdrucken bis zum achten Tag nach dem Stichtag. -/
def ausdruckeRechtzeitig (ausschreibung : Datum) (stichtag eingang : Nat) : Wertung :=
  abGiltAb ausschreibung (ofBool (decide (eingang ≤ vorwaerts stichtag 8)))

/-- § 27 Abs 4: Einwendungen binnen vier Tagen nach Zustellung der Verständigung. -/
def einwendungRechtzeitig (ausschreibung : Datum) (zustellung eingang : Nat) : Wertung :=
  abGiltAb ausschreibung (ofBool (decide (eingang ≤ vorwaerts zustellung 4)))

/-- § 28 Abs 1: Entscheidung binnen sechs Tagen nach Ende der Einsichtsfrist (Ende mit Verschiebung). -/
def entscheidungsfristEnde (stichtag : Nat) : Fristende.Ende :=
  Fristende.Ende.aus (vorwaerts (auflageEnde stichtag).frueh 6) (vorwaerts (auflageEnde stichtag).spaet 6)

/-- § 29 Abs 1: Beschwerde binnen zwei Tagen nach Zustellung der Entscheidung, beim Gemeindeamt (Magistrat) einzubringen. -/
def beschwerdeRechtzeitig (ausschreibung : Datum) (zustellung eingang : Nat) : Wertung :=
  abGiltAb ausschreibung (ofBool (decide (eingang ≤ vorwaerts zustellung 2)))

/-! ## Sätze -/

/-- **Satz (Antragsrecht, § 27 Abs 1):** genau Österreicher, die eingetragen sind oder das Wahlrecht beanspruchen. -/
theorem antragsberechtigt_gdw (o e b : Bool) :
    antragsberechtigt o e b = true ↔ o = true ∧ (e = true ∨ b = true) := by
  simp [antragsberechtigt]

/-- **Satz (nie früher, § 88 Abs 1):** Das Ende einer Tagesfrist liegt nie vor dem rechnerischen Tag. -/
theorem frist_nie_frueher (ereignis n : Nat) : ereignis + n ≤ vorwaerts ereignis n :=
  vorwaerts_nie_frueher _ _

/-- **Satz (Auflage, §§ 25, 88):** Stichtag Dienstag, 12. November 2024. Die Auflage beginnt am 26. November; der 23. und der 24. Tag
    danach sind Donnerstag, 5., und Freitag, 6. Dezember: bis zum 5. rechtzeitig, am 6. offen, am 7. verspätet, am 25. November noch
    nicht möglich. -/
theorem auflage_beispiel :
    let a : Datum := ⟨2024, 10, 30⟩
    let s := Datum.toTag ⟨2024, 11, 12⟩
    auflageBeginn s = Datum.toTag ⟨2024, 11, 26⟩ ∧
    berichtigungRechtzeitig a s (Datum.toTag ⟨2024, 11, 25⟩) = .nein ∧
    berichtigungRechtzeitig a s (Datum.toTag ⟨2024, 12, 5⟩) = .ja ∧
    berichtigungRechtzeitig a s (Datum.toTag ⟨2024, 12, 6⟩) = .offen ∧
    berichtigungRechtzeitig a s (Datum.toTag ⟨2024, 12, 7⟩) = .nein := by
  decide +kernel

/-- **Satz (Geltungsbeginn, am Beispiel der Einwendungsfrist):** Für den 2. September 2024 ist die Antwort offen, für den 3. September
    nicht. -/
theorem vor_giltAb_offen :
    einwendungRechtzeitig ⟨2024, 9, 2⟩ 100 101 = .offen ∧ einwendungRechtzeitig ⟨2024, 9, 3⟩ 100 101 = .ja := by
  decide +kernel

/-- **Satz (Ausschreibung, § 1 Abs 3):** Sonntag, 19. Jänner 2025, mit Stichtag am Tag der Ausschreibung ist zulässig; ein Montag ohne
    Ruhetag nicht, ein Stichtag vor der Ausschreibung nicht. -/
theorem ausschreibung_grenzen_bgld_ltwo :
    ausschreibungZulaessig ⟨2024, 10, 30⟩ ⟨2024, 10, 30⟩ ⟨2025, 1, 19⟩ false = .ja ∧
    ausschreibungZulaessig ⟨2024, 10, 30⟩ ⟨2024, 10, 29⟩ ⟨2025, 1, 19⟩ false = .nein ∧
    ausschreibungZulaessig ⟨2024, 10, 30⟩ ⟨2024, 10, 30⟩ ⟨2025, 1, 20⟩ false = .nein ∧
    ausschreibungZulaessig ⟨2024, 10, 30⟩ ⟨2024, 10, 30⟩ ⟨2025, 1, 20⟩ true = .ja ∧
    ausschreibungZulaessig ⟨2024, 10, 30⟩ ⟨2025, 2, 1⟩ ⟨2025, 1, 19⟩ false = .nein := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit und Grenzen) -/

/-- Zustellung am Montag, 2. Dezember 2024: zwei Tage (Beschwerde) enden am Mittwoch, 4.; vier Tage (Einwendung) am Freitag, 6. -/
example :
    let a : Datum := ⟨2024, 10, 30⟩
    let z := Datum.toTag ⟨2024, 12, 2⟩
    beschwerdeRechtzeitig a z (Datum.toTag ⟨2024, 12, 4⟩) = .ja ∧ beschwerdeRechtzeitig a z (Datum.toTag ⟨2024, 12, 5⟩) = .nein ∧
    einwendungRechtzeitig a z (Datum.toTag ⟨2024, 12, 6⟩) = .ja ∧ einwendungRechtzeitig a z (Datum.toTag ⟨2024, 12, 7⟩) = .nein := by
  decide +kernel

/-- Zustellung am Donnerstag, 5. Dezember 2024: zwei Tage enden am Samstag, also am Montag, 9. -/
example :
    beschwerdeRechtzeitig ⟨2024, 10, 30⟩ (Datum.toTag ⟨2024, 12, 5⟩) (Datum.toTag ⟨2024, 12, 9⟩) = .ja ∧
    beschwerdeRechtzeitig ⟨2024, 10, 30⟩ (Datum.toTag ⟨2024, 12, 5⟩) (Datum.toTag ⟨2024, 12, 10⟩) = .nein := by
  decide +kernel

/-- Stichtag 12. November 2024: Ausdrucke bis zum 20. November, die Entscheidung bis 11. oder 12. Dezember. -/
example :
    let a : Datum := ⟨2024, 10, 30⟩
    let s := Datum.toTag ⟨2024, 11, 12⟩
    ausdruckeRechtzeitig a s (Datum.toTag ⟨2024, 11, 20⟩) = .ja ∧ ausdruckeRechtzeitig a s (Datum.toTag ⟨2024, 11, 21⟩) = .nein ∧
    entscheidungsfristEnde s = .offen (Datum.toTag ⟨2024, 12, 11⟩) (Datum.toTag ⟨2024, 12, 12⟩) := by
  decide +kernel

/-- Endet der Ausschluss nach dem Stichtag, kann die Aufnahme begehrt werden; endet er am Stichtag, sagt § 21 Abs 2 Satz 2 nichts dazu. -/
example :
    let a : Datum := ⟨2024, 10, 30⟩
    let s := Datum.toTag ⟨2024, 11, 12⟩
    aufnahmeNachAusschluss a s (s + 1) (Datum.toTag ⟨2024, 12, 5⟩) = .ja ∧
    aufnahmeNachAusschluss a s (Datum.toTag ⟨2024, 12, 5⟩) (Datum.toTag ⟨2024, 12, 4⟩) = .offen ∧
    aufnahmeNachAusschluss a s s (Datum.toTag ⟨2024, 12, 5⟩) = .offen := by
  decide +kernel

example : antragsberechtigt true false true = true ∧ antragsberechtigt false true true = false := by decide

/-- Vor dem 26. Jänner 1996 offen, ab diesem Tag beantwortet. -/
example : ausschreibungZulaessig ⟨1996, 1, 25⟩ ⟨1996, 2, 1⟩ ⟨1996, 3, 3⟩ false = .offen ∧
    ausschreibungZulaessig ⟨1996, 1, 26⟩ ⟨1996, 2, 1⟩ ⟨1996, 3, 3⟩ false = .ja := by decide +kernel

end AustrianLawLean.BgldLTWO.Verzeichnis
