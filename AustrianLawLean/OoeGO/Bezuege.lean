import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Oö. Gemeindeordnung 1990: Aufwandsentschädigung, Sitzungsgeld und Verzicht (§ 34)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Gemeindeordnung 1990, Gesetzesnummer 10000288, Fassung vom 31. Dezember 2026, CC BY 4.0.
Die Gemeindeordnung gilt nicht für die Städte mit eigenem Statut (Linz, Wels, Steyr): für sie gelten die Stadtstatute.

Fassung: § 34 (`LOO40019372`, in Kraft seit 1. Oktober 2021).

Zitate (wörtlich, Auszüge):

* **§ 34 Abs 1:** „Den Vizebürgermeistern und den Fraktionsobmännern, die nicht zugleich Bürgermeister sind und einer Fraktion
  angehören, die aus mehr als einem Mitglied des Gemeinderates besteht, gebührt eine Aufwandsentschädigung.“
* **§ 34 Abs 3:** „Sie darf für Vizebürgermeister 40% und für die übrigen Mitglieder des Gemeindevorstands 25% des Bezugs des
  Bürgermeisters nicht übersteigen“
* **§ 34 Abs 4:** „Die Aufwandsentschädigung für die Fraktionsobmänner beträgt 12% des Bezugs des Bürgermeisters“ und „Hat ein
  Fraktionsobmann auf Grund der Abs. 2 und 3 mehrere Ansprüche auf eine Aufwandsentschädigung, ist ihm nur die jeweils höhere
  auszuzahlen.“
* **§ 34 Abs 5:** „Das Sitzungsgeld muß mindestens mit 1% und darf höchstens mit 3% des Bezuges des Bürgermeisters festgelegt
  werden.“
* **§ 34 Abs 6:** „Übt der Bürgermeister seine Funktion durch einen zusammenhängenden Zeitraum von wenigstens 14 Tagen nicht aus,
  gebührt dem Vizebürgermeister, der den Bürgermeister in seiner Funktion während dieses Zeitraumes vertritt, eine
  Aufwandsentschädigung“
* **§ 34 Abs 8:** „Die Verzichtserklärung wird mit dem auf das Einlangen beim Gemeindeamt folgenden Monatsersten wirksam, sofern die
  Landesregierung nicht innerhalb von vier Wochen ab Vorlage den Verzicht mit Bescheid für unzulässig erklärt.“ und „Ein solcher
  Widerruf wird mit dem auf das Einlangen beim Gemeindeamt folgenden Monatsersten wirksam.“

Die Prozentsätze des Abs 2 (nach Einwohnerzahl und Rang) stehen als Tabelle im Gesetz; sie sind in `vizeProzent` übertragen. Geldbeträge
stehen in Cent. `bezug` ist der Bezug des Bürgermeisters nach § 2 Abs 1 Oö. Gemeinde-Bezügegesetz 1998 (Eingabe).

## Geltungsbeginn

Die heutigen Sätze gelten seit 1. Oktober 2021 und nur für Mandatarinnen und Mandatare, die ab der Angelobung nach der allgemeinen
Wahl 2021 angelobt wurden (LGBl. Nr. 92/2018, Art III Abs 3; LGBl. Nr. 16/2019, Art II Abs 2; davor `LOO40019371` mit anderen
Sätzen, etwa 13 % und 9 % in Gemeinden bis 1 000 Einwohner und höchstens 50 % nach Abs 3). Die Funktionen nehmen den Stichtag
(Abs 5, 6 und 8) bzw. dazu die Tatsache `angelobtAb2021` (Abs 2 bis 4) und antworten sonst mit `none`. `vizeProzent`,
`auszahlung`, die Monatsersten, `verzicht` und `verzichtOhneWiderruf` sind reine Rechenschritte ohne Stichtag; die Alt-Regel für Abs 5, 6 und 8 ist nicht anders, weil
Art III Abs 3 nur Abs 2, 3, 4 und 6a alt weitergelten lässt.

§ 34 Abs 6 ist durch LGBl. Nr. 121/2026 neu gefasst (Vertretung nach § 36 Abs 1 oder 2): `vertretungsEntschaedigung` gibt ab
1. Jänner 2027 `none`, die neue Fassung steht in `OoeGO.Novelle2027Verfahren.vertretungsEntschaedigung`.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (VwGH, Norm „GdO OÖ 1990 §34“): ein Rechtssatz, VwGH 5. Juni 2002, 2002/08/0012
(ECLI:AT:VWGH:2002:2002080012.X05), zur Frage, ob die Tätigkeit eines Fraktionsobmanns Erwerbstätigkeit im Sinn des
Arbeitslosenversicherungsrechts ist; er betrifft keine hier gerechnete Frage.

## Befunde

* **Ein Fraktionsobmann, der auch Vizebürgermeister ist:** Abs 4 sagt, bei Ansprüchen „auf Grund der Abs. 2 und 3“ werde nur die
  höhere ausgezahlt. Ob der Anspruch als Fraktionsobmann (Abs 4) dazukommt, sagt der Wortlaut nicht; das Modell gibt `none`, sobald
  die beiden Lesarten verschieden ausgehen (`auszahlung`).
* **Verzicht:** Er wirkt ab dem nächsten Monatsersten, auch wenn die Vier-Wochen-Frist der Landesregierung dann noch läuft; bis zu
  ihrem Ablauf ist er schwebend (`verzicht`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Abs 4 nennt für die höhere Aufwandsentschädigung nur die Abs 2 und 3, nicht Abs 4 selbst.
* Abs 2 nennt für Gemeinden bis 1 000 Einwohner keine dritte Vizebürgermeisterin und keinen dritten Vizebürgermeister.

## Nicht modelliert

* Die Höhe der Entschädigung für die Vertretung nach Abs 6 (aliquoter Anteil, Sonderzahlungen, Reisekosten): die Teilung sagt der
  Text nicht.
* Abs 7 (Ersatz des Verdienstentgangs; Ausmaß durch Verordnung der Landesregierung), Abs 9 und 10 (Anfall, Auszahlung,
  Reisekosten nach dem Oö. Gemeinde-Bezügegesetz 1998).
* § 34 Abs 8: befristeter und teilweiser Verzicht.
* Die Erklärung nach Art III Abs 4 der Übergangsbestimmungen (hauptberufliche Bürgermeister).
* Die Einwohnerzahl nach § 2 Abs 5 Oö. Gemeinde-Bezügegesetz 1998 (Eingabe).
-/

-- Modultabelle: § 34 Oö. GemO | `vizeProzent_monoton`, `verspaeteter_bescheid_hindert_nicht`

namespace AustrianLawLean.OoeGO.Bezuege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der heutigen Sätze. -/
def beginn : Datum := ⟨2021, 10, 1⟩

/-- Die Sätze gelten für den Stichtag und die Person. -/
def anwendbar (angelobtAb2021 : Bool) (stichtag : Datum) : Bool := angelobtAb2021 && Datum.le beginn stichtag

/-- § 34 Abs 2: Prozentsatz für die `rang`-te Vizebürgermeisterin bzw. den `rang`-ten Vizebürgermeister. `none`: Die Tabelle nennt
keinen Satz (Rang 0 oder über 3, oder Rang 3 bis 1 000 Einwohner). -/
def vizeProzent (einwohner rang : Nat) : Option Nat :=
  if einwohner ≤ 1000 then (if rang = 1 then some 12 else if rang = 2 then some 8 else none)
  else if einwohner ≤ 4500 then
    (if rang = 1 then some 17 else if rang = 2 then some 12 else if rang = 3 then some 9 else none)
  else if einwohner ≤ 15000 then
    (if rang = 1 then some 21 else if rang = 2 then some 15 else if rang = 3 then some 11 else none)
  else (if rang = 1 then some 30 else if rang = 2 then some 22 else if rang = 3 then some 15 else none)

/-- § 34 Abs 2: die Aufwandsentschädigung in Hundertstel Cent (Bezug in Cent mal Prozentsatz), damit nichts gerundet wird. -/
def vizeAufwand (einwohner rang bezug : Nat) (angelobtAb2021 : Bool) (stichtag : Datum) : Option Nat :=
  if anwendbar angelobtAb2021 stichtag then (vizeProzent einwohner rang).map (bezug * ·) else none

/-- § 34 Abs 1 und 4: Anspruch als Fraktionsobmann: nicht zugleich Bürgermeister und Fraktion mit mehr als einem Mitglied. -/
def fraktionsAnspruch (istBuergermeister : Bool) (fraktionsMitglieder : Nat) : Bool :=
  !istBuergermeister && decide (2 ≤ fraktionsMitglieder)

/-- § 34 Abs 4: die Aufwandsentschädigung der Fraktionsobfrau oder des Fraktionsobmanns, 12 % des Bezugs, in Hundertstel Cent. -/
def fraktionsAufwand (bezug : Nat) (istBuergermeister : Bool) (fraktionsMitglieder : Nat) (angelobtAb2021 : Bool)
    (stichtag : Datum) : Option Nat :=
  if anwendbar angelobtAb2021 stichtag then
    some (if fraktionsAnspruch istBuergermeister fraktionsMitglieder then bezug * 12 else 0)
  else none

/-- § 34 Abs 4 letzter Satz: was einem Fraktionsobmann mit Ansprüchen nach Abs 2 (`abs2`), Abs 3 (`abs3`) und Abs 4 (`abs4`)
auszuzahlen ist (alle in derselben Einheit, 0 = kein Anspruch). Nach dem Wortlaut wird von Abs 2 und 3 die höhere gezahlt. Ob Abs 4
daneben gebührt oder in den Vergleich eingeht, ist offen: Weichen die Lesarten ab, ist das Ergebnis `none`. -/
def auszahlung (abs2 abs3 abs4 : Nat) : Option Nat :=
  let dazu := max abs2 abs3 + abs4
  let vergleich := max (max abs2 abs3) abs4
  if dazu = vergleich then some dazu else none

/-- Die Rolle im Sinn des § 34 Abs 3. -/
inductive Rolle where
  | vizebuergermeister | vorstandsmitglied
  deriving DecidableEq, Repr

/-- Die Höchstsätze des Abs 3. -/
def hoechstsatz : Rolle → Nat
  | .vizebuergermeister => 40
  | .vorstandsmitglied => 25

/-- § 34 Abs 3: durch Verordnung festgesetzte Entschädigung für wichtige Aufgaben. `betrag` und `bezug` in Cent. `angemessen` ist
die Bedachtnahme auf Arbeitsbelastung und Aufwand (Wertung). Ein `ja` heißt nur, dass die hier geprüften Voraussetzungen nicht
entgegenstehen. -/
def verordnungsAufwand (rolle : Rolle) (wichtigeAufgaben perVerordnung istBuergermeister : Bool) (bezug betrag : Nat)
    (angemessen : Wertung) (angelobtAb2021 : Bool) (stichtag : Datum) : Option Wertung :=
  if anwendbar angelobtAb2021 stichtag then
    some (Wertung.und (Wertung.ofBool (wichtigeAufgaben && perVerordnung && !istBuergermeister &&
      decide (betrag * 100 ≤ bezug * hoechstsatz rolle))) angemessen)
  else none

/-- § 34 Abs 5: Sitzungsgeld gebührt Mitgliedern des Gemeindevorstandes und (Ersatz-)Mitgliedern des Gemeinderates für die Teilnahme
an Sitzungen, wenn weder eine Aufwandsentschädigung nach Abs 1 bis 4 noch ein Bezug nach dem Oö. Gemeinde-Bezügegesetz 1998
gebührt. -/
def sitzungsgeldAnspruch (mitglied teilgenommen aufwandsentschaedigung bezugNachBezuegegesetz : Bool) (stichtag : Datum) :
    Option Bool :=
  seit beginn stichtag (mitglied && teilgenommen && !aufwandsentschaedigung && !bezugNachBezuegegesetz)

/-- § 34 Abs 5: Das Sitzungsgeld liegt zwischen 1 % und 3 % des Bezugs des Bürgermeisters. -/
def sitzungsgeldHoeheZulaessig (bezug betrag : Nat) (stichtag : Datum) : Option Bool :=
  seit beginn stichtag (decide (bezug ≤ betrag * 100 ∧ betrag * 100 ≤ bezug * 3))

/-- § 34 Abs 6: Vertritt die Vizebürgermeisterin oder der Vizebürgermeister während eines zusammenhängenden Zeitraums von
`tage` Tagen, in denen der Bürgermeister die Funktion nicht ausübt, gebührt ab 14 Tagen die Entschädigung für die Vertretung,
und die nach Abs 2 ruht. -/
def vertretungsEntschaedigung (tage : Nat) (vertritt : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.le ⟨2027, 1, 1⟩ stichtag then none
  else seit beginn stichtag (vertritt && decide (14 ≤ tage))

/-- § 34 Abs 8 Sätze 1, 3 und 4: die Voraussetzungen des Verzichts. `verlust` ist der Nachweis, dass durch die Geldleistungen
pensions-, sozial- oder arbeitslosenversicherungsrechtliche Ansprüche verloren gehen, `nachteilUebersteigt`, dass der Nachteil den
Anspruch übersteigt. -/
def verzichtZulaessig (verlust nachteilUebersteigt : Wertung) (schriftlich begruendet unterlagenAngeschlossen
    beimGemeindeamt : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag
    (Wertung.und (Wertung.ofBool (schriftlich && begruendet && unterlagenAngeschlossen && beimGemeindeamt))
      (Wertung.und verlust nachteilUebersteigt))

/-- Der auf `einlangen` folgende Monatserste (§ 34 Abs 8). -/
def folgenderMonatserster (einlangen : Datum) : Datum :=
  if einlangen.monat < 12 then ⟨einlangen.jahr, einlangen.monat + 1, 1⟩ else ⟨einlangen.jahr + 1, 1, 1⟩

/-- Stand eines formgerechten Verzichts an einem Tag. -/
inductive Verzichtsstand where
  | nochNichtWirksam
  | wirksamSchwebend
  | wirksam
  | fuerUnzulaessigErklaert
  | widerrufen
  | offen
  deriving DecidableEq, Repr

/-- § 34 Abs 8 Sätze 6 und 7 ohne Widerruf. Ein Bescheid zählt erst ab seinem Tag. Innerhalb von vier Wochen ab Vorlage erlassen,
hindert er; fällt der letzte Tag auf einen freien Tag, ist bis zum nächsten Werktag offen, ob die Frist noch läuft. -/
def verzichtOhneWiderruf (einlangen vorlage : Datum) (bescheid : Option Datum) (heute : Datum) : Verzichtsstand :=
  let ergangen : Option Datum := bescheid.filter (fun b => Datum.le b heute)
  let rechtzeitig : Wertung := match ergangen with
    | none => .nein
    | some b => binnenTagen vorlage b 28
  match rechtzeitig with
  | .ja => .fuerUnzulaessigErklaert
  | .offen => .offen
  | .nein =>
    if Datum.lt heute (folgenderMonatserster einlangen) then .nochNichtWirksam
    else if ergangen.isSome then .wirksam
    else if Datum.lt heute vorlage then .wirksamSchwebend
    else match binnenTagen vorlage heute 28 with
      | .ja => .wirksamSchwebend
      | .offen => .offen
      | .nein => .wirksam

/-- § 34 Abs 8: `einlangen` beim Gemeindeamt, `vorlage` bei der Landesregierung, `bescheid` der Tag eines Unzulässigkeitsbescheides,
`widerruf` das Einlangen eines schriftlichen Widerrufs (er wirkt ab dem folgenden Monatsersten, letzter Satz). -/
def verzicht (einlangen vorlage : Datum) (bescheid widerruf : Option Datum) (heute : Datum) : Verzichtsstand :=
  if (widerruf.map fun w => Datum.le (folgenderMonatserster w) heute) = some true then .widerrufen
  else verzichtOhneWiderruf einlangen vorlage bescheid heute

/-- § 34 Abs 8 letzter Satz: Ein schriftlicher Widerruf wirkt ab dem auf das Einlangen folgenden Monatsersten. -/
def widerrufWirktAb (einlangen : Datum) : Datum := folgenderMonatserster einlangen

/-! ## Sätze und Beispiele -/

/-- Größere Gemeinden zahlen nie weniger: Für jeden Rang, für den beide Größenklassen einen Satz nennen, steigt der Satz nicht
mit sinkender Einwohnerzahl. -/
theorem vizeProzent_monoton (e₁ e₂ rang p₁ p₂ : Nat) (h : e₁ ≤ e₂) (h₁ : vizeProzent e₁ rang = some p₁)
    (h₂ : vizeProzent e₂ rang = some p₂) : p₁ ≤ p₂ := by
  unfold vizeProzent at h₁ h₂
  repeat' split at h₁
  all_goals repeat' split at h₂
  all_goals simp only [Option.some.injEq, reduceCtorEq] at h₁ h₂
  all_goals omega

/-- Die Grenzen der Größenklassen: 1 000, 4 500 und 15 000 Einwohner. -/
example : vizeProzent 1000 1 = some 12 ∧ vizeProzent 1001 1 = some 17 ∧ vizeProzent 4500 3 = some 9 ∧
    vizeProzent 4501 3 = some 11 ∧ vizeProzent 15000 2 = some 15 ∧ vizeProzent 15001 2 = some 22 ∧
    vizeProzent 1000 3 = none ∧ vizeProzent 20000 4 = none ∧ vizeProzent 20000 0 = none := by decide

/-- 3 000 € Bezug, erster Vizebürgermeister in einer Gemeinde mit 3 000 Einwohnern: 17 %, also 510 €. Vor dem 1. Oktober 2021 oder
ohne Angelobung nach der Wahl 2021 gibt das Modell keinen Betrag. -/
example : vizeAufwand 3000 1 300000 true ⟨2027, 1, 1⟩ = some 5100000 ∧
    vizeAufwand 3000 1 300000 true ⟨2021, 9, 30⟩ = none ∧
    vizeAufwand 3000 1 300000 false ⟨2027, 1, 1⟩ = none ∧
    fraktionsAufwand 300000 false 2 true ⟨2027, 1, 1⟩ = some 3600000 ∧
    fraktionsAufwand 300000 false 1 true ⟨2027, 1, 1⟩ = some 0 ∧
    fraktionsAufwand 300000 true 5 true ⟨2027, 1, 1⟩ = some 0 := by decide

/-- Ohne Fraktionsobmann-Anspruch zählt die höhere von Abs 2 und 3; kommt Abs 4 dazu, weichen die Lesarten ab. -/
example : auszahlung 510 800 0 = some 800 ∧ auszahlung 0 0 360 = some 360 ∧ auszahlung 510 0 360 = none := by decide

/-- Trifft ein Anspruch nach Abs 4 auf einen nach Abs 2 oder 3, legt das Modell keinen Betrag fest. -/
theorem auszahlung_offen_bei_abs4 (a b c : Nat) (hc : 0 < c) (h : 0 < max a b) : auszahlung a b c = none := by
  unfold auszahlung
  have : ¬ (max a b + c = max a (max b c)) := by omega
  simp [this, Nat.max_assoc]

example : auszahlung 1 0 1 = none := auszahlung_offen_bei_abs4 1 0 1 (by decide) (by decide)

/-- 40 % für Vizebürgermeister, 25 % für die übrigen Vorstandsmitglieder; bei 3 000 € Bezug also 1 200 € und 750 €. -/
example : verordnungsAufwand .vizebuergermeister true true false 300000 120000 .ja true ⟨2027, 1, 1⟩ = some .ja ∧
    verordnungsAufwand .vizebuergermeister true true false 300000 120001 .ja true ⟨2027, 1, 1⟩ = some .nein ∧
    verordnungsAufwand .vorstandsmitglied true true false 300000 75000 .ja true ⟨2027, 1, 1⟩ = some .ja ∧
    verordnungsAufwand .vorstandsmitglied true true false 300000 75001 .offen true ⟨2027, 1, 1⟩ = some .nein ∧
    verordnungsAufwand .vorstandsmitglied true false false 300000 100 .ja true ⟨2027, 1, 1⟩ = some .nein := by decide

/-- Sitzungsgeld bei 3 000 € Bezug: mindestens 30 €, höchstens 90 €. -/
example : sitzungsgeldHoeheZulaessig 300000 3000 ⟨2027, 1, 1⟩ = some true ∧
    sitzungsgeldHoeheZulaessig 300000 2999 ⟨2027, 1, 1⟩ = some false ∧
    sitzungsgeldHoeheZulaessig 300000 9000 ⟨2027, 1, 1⟩ = some true ∧
    sitzungsgeldHoeheZulaessig 300000 9001 ⟨2027, 1, 1⟩ = some false ∧
    sitzungsgeldAnspruch true true false false ⟨2027, 1, 1⟩ = some true ∧
    sitzungsgeldAnspruch true false false false ⟨2027, 1, 1⟩ = some false ∧
    sitzungsgeldAnspruch false true false false ⟨2027, 1, 1⟩ = some false ∧
    sitzungsgeldAnspruch true true true false ⟨2027, 1, 1⟩ = some false ∧
    sitzungsgeldAnspruch true true false true ⟨2027, 1, 1⟩ = some false := by decide

example : vertretungsEntschaedigung 14 true ⟨2026, 12, 31⟩ = some true ∧
    vertretungsEntschaedigung 13 true ⟨2026, 12, 31⟩ = some false ∧
    vertretungsEntschaedigung 30 false ⟨2026, 12, 31⟩ = some false := by decide

/-- § 34 Abs 6 ist ab 1. Jänner 2027 neu gefasst. -/
example : vertretungsEntschaedigung 14 true ⟨2027, 1, 1⟩ = none := by decide

example : verzichtZulaessig .ja .ja true true true true ⟨2027, 1, 1⟩ = some .ja ∧
    verzichtZulaessig .ja .offen true true true true ⟨2027, 1, 1⟩ = some .offen ∧
    verzichtZulaessig .ja .ja true false true true ⟨2027, 1, 1⟩ = some .nein := by decide

/-- Ohne Bescheid: Einlangen 10. März 2027, Vorlage am 15. März: ab 1. April wirksam, bis 12. April noch schwebend. Bei Vorlage am
13. März fällt der 28. Tag auf den Samstag, 10. April: am Montag, 12. April, ist offen, ob die Frist noch läuft. -/
example : verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ none none ⟨2027, 3, 31⟩ = .nochNichtWirksam ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ none none ⟨2027, 4, 1⟩ = .wirksamSchwebend ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ none none ⟨2027, 4, 13⟩ = .wirksam ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 13⟩ none none ⟨2027, 4, 12⟩ = .offen ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 13⟩ (some ⟨2027, 4, 12⟩) none ⟨2027, 4, 12⟩ = .offen ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ (some ⟨2027, 4, 12⟩) none ⟨2027, 5, 1⟩ = .fuerUnzulaessigErklaert ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ (some ⟨2027, 4, 12⟩) none ⟨2027, 4, 1⟩ = .wirksamSchwebend ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ (some ⟨2027, 4, 13⟩) none ⟨2027, 5, 1⟩ = .wirksam ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ none (some ⟨2027, 5, 3⟩) ⟨2027, 5, 31⟩ = .wirksam ∧
    verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ none (some ⟨2027, 5, 3⟩) ⟨2027, 6, 1⟩ = .widerrufen ∧
    widerrufWirktAb ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide +kernel

/-- Ein Bescheid, der feststehend nach Ablauf der vier Wochen ergangen ist, hindert nicht: Ab dem folgenden Monatsersten ist der
nicht widerrufene Verzicht wirksam. -/
theorem verspaeteter_bescheid_hindert_nicht (einlangen vorlage b heute : Datum) (h : binnenTagen vorlage b 28 = .nein)
    (hb : Datum.le b heute = true) (hm : Datum.lt heute (folgenderMonatserster einlangen) = false) :
    verzicht einlangen vorlage (some b) none heute = .wirksam := by
  unfold verzicht verzichtOhneWiderruf
  simp [h, hb, hm, Option.filter]

example : verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ (some ⟨2027, 4, 30⟩) none ⟨2027, 5, 3⟩ = .wirksam :=
  verspaeteter_bescheid_hindert_nicht _ _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

end AustrianLawLean.OoeGO.Bezuege
