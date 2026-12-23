import AustrianLawLean.EheG.Geltung
import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EPG.Aufloesung

/-!
# Schuldausspruch: Mitschuld ohne Widerklage und Ausspruch bei Scheidung aus anderen Gründen (§§ 60 Abs 3, 61 EheG)

§ 60 Abs 1 und 2 (Verschulden des Beklagten, beide schuldig, überwiegende Schuld) stehen in `EheG.Scheidung`
(`schuldausspruch`); hier kommt hinzu, wann die Mitschuld des Klägers auf Antrag auszusprechen ist und was bei einer Scheidung
aus anderen Gründen gilt.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 60 (`NOR40013415`), § 61
(`NOR40192570`); § 61 Fassungen bis 30. Juni 2018 (`NOR40013417`, `NOR12024801`).

Zitate:
* **§ 60 Abs 3 EheG:** „Auch ohne Erhebung einer Widerklage ist auf Antrag des Beklagten die Mitschuld des Klägers auszusprechen,
  wenn die Ehe wegen einer Verfehlung des Beklagten geschieden wird und dieser zur Zeit der Erhebung der Klage oder später auf
  Scheidung wegen Verschuldens hätte klagen können. Hatte der Beklagte bei der Klageerhebung das Recht, die Scheidung wegen
  Verschuldens des Klägers zu begehren, bereits verloren, so ist dem Antrag gleichwohl stattzugeben, wenn dies der Billigkeit
  entspricht. Abs. 2 Satz 2 gelten entsprechend.“
* **§ 61 Abs 1 EheG:** „Wird die Ehe auf Klage und Widerklage geschieden und trifft nur einen Ehegatten ein Verschulden, so ist
  dies im Urteil auszusprechen.“
* **§ 61 Abs 2 EheG:** „Wird die Ehe lediglich auf Grund der §§ 50 und 52 geschieden und hätte der Beklagte zur Zeit der Erhebung
  der Klage oder später auf Scheidung wegen Verschuldens des Klägers klagen können, so ist auch ohne Erhebung einer Widerklage auf
  Antrag des Beklagten auszusprechen, daß den Kläger ein Verschulden trifft. Hatte der Beklagte bei der Klageerhebung das Recht,
  die Scheidung wegen Verschuldens des Klägers zu begehren, bereits verloren, so ist dem Antrag gleichwohl stattzugeben, wenn dies
  der Billigkeit entspricht.“
* **§ 61 Abs 3 EheG:** „Wird die Ehe nach § 55 geschieden und hat der Kläger die Zerrüttung allein oder überwiegend verschuldet, so
  ist dies auf Antrag des Beklagten im Urteil auszusprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 61: 61 Treffer, 30 gelesen; die übrigen 31 sind nicht gelesen.
* § 61 Abs 2, OGH **RS0057233** (`ECLI:AT:OGH0002:1971:RS0057233`, 5Ob106/71): »Ein Antrag nach § 61 Abs 2 EheG kann als
  Rechtsmißbrauch sittlich nicht gerechtfertigt sein, wenn eine Gesamtwürdigung des Verlaufes der Ehe und des Verhaltens beider
  Ehegatten vor und nach der Zerrüttung der Ehe ergibt, daß eine einseitige Schuldfestsetzung gegen den Kläger der Billigkeit grob
  widerspricht. In der Regel wird sich der Schuldantrag des beklagten Ehegatten schon dann als Rechtsmißbrauch darstellen, wenn das
  Verschulden dieses Ehegatten an der Zerrüttung der Ehe ebenso schwer oder schwerer wiegt als das des Klägers.« Einordnung: in `ausspruch61Abs2` (`rechtsmissbrauch`), bei Rechtsmissbrauch kein Ausspruch.
* § 61 Abs 2, OGH **RS0057247** (`ECLI:AT:OGH0002:1966:RS0057247`, 5Ob240/66): »Der Verschuldensantrag des Beklagten kann auch auf
  verziehene Eheverfehlungen des Klägers gestützt werden, wenn dies der Billigkeit entspricht.« Einordnung: Teil der Wertung
  `billig`.
* § 61 Abs 3, OGH **RS0057256** (`ECLI:AT:OGH0002:1982:RS0057256`, 5Ob727/82): Ein Scheidungstatbestand muss nicht verwirklicht sein;
  es kommt auf die Schuld an der Zerrüttung an. **RS0057057** (`ECLI:AT:OGH0002:1975:RS0057057`), **RS0057251**
  (`ECLI:AT:OGH0002:1982:RS0057251`), **RS0057262**, **RS0057268**, **RS0056751**, **RS0056755**: Wann die Schuld überwiegt.
  Einordnung: Teil der Eingabe `klaegerAlleinOderUeberwiegend`.
* § 60 Abs 3, OGH **RS0109404** (`ECLI:AT:OGH0002:1998:RS0109404`, 9Ob41/98i): Der Mitschuldantrag muss nicht unter Hinweis auf das
  Gesetz gestellt werden. Einordnung: `antrag`.
* **RS0130424** (`ECLI:AT:OGH0002:2015:RS0130424`), **RS0057487**, **RS0057224**, **RS0057271**, **RS0057050**, **RS0133411**,
  **RS0132265**, **RS0115545**: Fristen, ausländische Urteile, Unterhaltsfolgen; nicht modelliert.

## Spannungen

### § 61 Abs 2: Rechtsmissbrauch begrenzt den Antrag

**Art:** Einschränkung
**Wortlaut:** „so ist … auf Antrag des Beklagten auszusprechen“.
**Rechtsprechung:** RS0057233: der Antrag kann rechtsmissbräuchlich sein.
**Modell:** Die Wertung `rechtsmissbrauch` ist Eingabe; ohne entschiedene Wertung bleibt das Ergebnis `offen`.

## Annahmen

* § 61 Abs 2: Die Fassungen 2000 bis 30. Juni 2018 (`NOR40013417`) nannten „§§ 50 bis 53“; für eine Scheidung allein nach den
  §§ 50 und 52 ist die Regel dieselbe, die Funktion rechnet sie mit. Vor 2000 (`NOR12024801`) kam „§ 57 Abs. 3 findet
  entsprechende Anwendung.“ dazu; dafür antwortet sie `offen`. Scheidungen nach §§ 51 und 53 sind nicht gerechnet.
* „Lediglich auf Grund der §§ 50 und 52“: Scheidung allein aus diesen Gründen (Eingabe).
* Art XXIII § 3 Abs 4 BGBl 280/1978 (Urteil nach dem alten § 55): § 61 Abs 3 ist dann `offen`, mit und ohne Antrag (altes Recht
  nicht gelesen).

## Nicht modelliert

* § 60 Abs 1 und 2: `EheG.Scheidung`.
* Unterhaltsfolgen der Aussprüche (§§ 66 ff, § 69).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60 Abs 3, 61 EheG (Mitschuld auf Antrag, Ausspruch bei Scheidung ohne Verschuldensklage) | `ehegAlleinSchuldigBeiWiderklage`, `ehegMitschuldWieEPG`, `ehegRechtsmissbrauchHindertAusspruch`, `ehegMitschuldOhneAntragNie`

namespace AustrianLawLean.EheG.Verschuldensausspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ob der Beklagte selbst wegen Verschuldens des Klägers hätte klagen können. -/
inductive Klagerecht where
  /-- Zur Zeit der Klageerhebung oder später. -/
  | beiKlageOderSpaeter
  /-- Bei der Klageerhebung schon verloren. -/
  | beiKlageVerloren
  /-- Nie. -/
  | nie
  deriving DecidableEq, Repr

/-- Die Bedingung, die §§ 60 Abs 3 und 61 Abs 2 gemeinsam haben. `billig`: Wertung des Gerichts. -/
def antragBegruendet (r : Klagerecht) (billig : Wertung) : Wertung :=
  match r with
  | .beiKlageOderSpaeter => .ja
  | .beiKlageVerloren => billig
  | .nie => .nein

/-- § 60 Abs 3: Ist die Mitschuld des Klägers auszusprechen? `antrag`: des Beklagten; `verfehlungBeklagter`: die Ehe wird wegen
    seiner Verfehlung geschieden. Das Ergebnis speist `EheG.Scheidung.schuldausspruch`.
    * @key 10001871/p60/abs3
    * @nicht-modelliert 10001871/p60/abs1: steht in `EheG.Scheidung.schuldausspruch`.
    * @nicht-modelliert 10001871/p60/abs2: steht in `EheG.Scheidung.schuldausspruch`. -/
def mitschuld60 (antrag verfehlungBeklagter : Bool) (r : Klagerecht) (billig : Wertung) : Wertung :=
  Wertung.und (.ofBool (antrag && verfehlungBeklagter)) (antragBegruendet r billig)

/-- Die Parteien. -/
inductive Partei where
  /-- Kläger. -/
  | klaeger
  /-- Beklagter. -/
  | beklagter
  deriving DecidableEq, Repr

/-- § 61 Abs 1: Wird die Ehe auf Klage und Widerklage geschieden (`klageUndWiderklage`) und trifft nur einen ein Verschulden,
    wen nennt das Urteil? `none`: Abs 1 greift nicht.
    * @key 10001871/p61/abs1 -/
def ausspruch61Abs1 (klageUndWiderklage klaegerSchuld beklagterSchuld : Bool) : Option Partei :=
  if !klageUndWiderklage then none
  else if klaegerSchuld && !beklagterSchuld then some .klaeger
  else if beklagterSchuld && !klaegerSchuld then some .beklagter
  else none

/-- § 61 Abs 2 (Scheidung lediglich nach §§ 50 und 52): Ist auf Antrag auszusprechen, dass den Kläger ein Verschulden trifft?
    `rechtsmissbrauch`: RS0057233. `schriftsatz`: Tag des verfahrenseinleitenden Schriftsatzes; vor dem 1. Jänner 2000 stand im
    Abs 2 zusätzlich „§ 57 Abs. 3 findet entsprechende Anwendung.“, was das Modell nicht rechnet (dann `offen`, außer es fehlt
    Antrag oder Scheidungsart).
    * @key 10001871/p61/abs2/satz1
    * @key 10001871/p61/abs2/satz2 -/
def ausspruch61Abs2 (schriftsatz : Datum) (lediglich50oder52 antrag : Bool) (r : Klagerecht) (billig rechtsmissbrauch : Wertung) :
    Wertung :=
  if Datum.lt schriftsatz ⟨2000, 1, 1⟩ then Wertung.und (.ofBool (lediglich50oder52 && antrag)) .offen
  else Wertung.und (Wertung.und (.ofBool (lediglich50oder52 && antrag)) (antragBegruendet r billig)) rechtsmissbrauch.nicht

/-- § 61 Abs 3 (Scheidung nach § 55): Ist das Verschulden des Klägers auszusprechen?
    `klaegerAlleinOderUeberwiegend`: hat die Zerrüttung allein oder überwiegend verschuldet. `urteilAlt55`: das Urteil beruht auf
    der früheren Fassung des § 55; dann ist § 61 in der Fassung 1978 nicht anzuwenden (Art XXIII § 3 Abs 4 BGBl 280/1978) und das
    bisherige Recht maßgeblich (Abs 6), das nicht gelesen ist: `offen`, auch ohne Antrag, denn das Antragserfordernis steht
    selbst in der nicht anzuwendenden Fassung.
    * @key 10001871/p61/abs3
    * @key 10001871/art23p3/abs4 -/
def ausspruch61Abs3 (urteilAlt55 scheidungNach55 antrag : Bool) (klaegerAlleinOderUeberwiegend : Wertung) : Wertung :=
  if urteilAlt55 && scheidungNach55 then .offen
  else Wertung.und (.ofBool (scheidungNach55 && antrag)) klaegerAlleinOderUeberwiegend

/-! ## Sätze -/

/-- Ohne Antrag gibt es weder Mitschuld nach § 60 Abs 3 noch Ausspruch nach § 61 Abs 2 oder 3 (Abs 3 in der Fassung 1978). -/
theorem ehegMitschuldOhneAntragNie (s : Datum) (v : Bool) (r : Klagerecht) (b m w : Wertung) :
    mitschuld60 false v r b = .nein ∧ ausspruch61Abs2 s v false r b m = .nein ∧ ausspruch61Abs3 false v false w = .nein := by
  refine ⟨?_, ?_, ?_⟩
  · cases r <;> cases b <;> rfl
  · unfold ausspruch61Abs2
    split <;> cases v <;> cases r <;> cases b <;> cases m <;> rfl
  · cases v <;> cases w <;> rfl

/-- Bei entschiedenen Werten antwortet § 60 Abs 3 wie § 15 Abs 3 EPG (`EPG.Aufloesung.mitschuld` ohne Widerklage). -/
theorem ehegMitschuldWieEPG (v a billig : Bool) :
    mitschuld60 a v .beiKlageOderSpaeter (.ofBool billig) = .ofBool (EPG.Aufloesung.mitschuld v false a false billig) ∧
    mitschuld60 a v .beiKlageVerloren (.ofBool billig) = .ofBool (EPG.Aufloesung.mitschuld v false a true billig) := by
  cases v <;> cases a <;> cases billig <;> decide

/-- § 61 Abs 1 nennt den allein Schuldigen, nur bei Klage und Widerklage. -/
theorem ehegAlleinSchuldigBeiWiderklage :
    ausspruch61Abs1 true true false = some .klaeger ∧ ausspruch61Abs1 true false true = some .beklagter ∧
    ausspruch61Abs1 true true true = none ∧ ausspruch61Abs1 false true false = none := by decide

/-- § 61 Abs 2 und 3: Der Antrag setzt die Art der Scheidung voraus. -/
theorem ehegAusspruchNurInSeinemFall :
    ausspruch61Abs2 ⟨2027, 1, 1⟩ false true .beiKlageOderSpaeter .ja .nein = .nein ∧
    ausspruch61Abs2 ⟨2027, 1, 1⟩ true true .beiKlageVerloren .ja .nein = .ja ∧
    ausspruch61Abs2 ⟨2027, 1, 1⟩ true true .beiKlageVerloren .nein .nein = .nein ∧
    ausspruch61Abs2 ⟨2027, 1, 1⟩ true true .nie .ja .nein = .nein ∧
    ausspruch61Abs3 false true true .ja = .ja ∧ ausspruch61Abs3 false false true .ja = .nein ∧
    ausspruch61Abs3 true true true .ja = .offen ∧ ausspruch61Abs3 true true true .nein = .offen ∧
    ausspruch61Abs3 true false true .ja = .nein ∧ ausspruch61Abs3 true true false .ja = .offen ∧
    ausspruch61Abs3 false true false .ja = .nein := by decide

/-- Ein festgestellter Rechtsmissbrauch hindert den Ausspruch nach § 61 Abs 2, ohne Wertung bleibt er offen. -/
theorem ehegRechtsmissbrauchHindertAusspruch :
    ausspruch61Abs2 ⟨2027, 1, 1⟩ true true .beiKlageOderSpaeter .nein .ja = .nein ∧
    ausspruch61Abs2 ⟨2027, 1, 1⟩ true true .beiKlageOderSpaeter .nein .offen = .offen ∧
    ausspruch61Abs2 ⟨2027, 1, 1⟩ true true .beiKlageOderSpaeter .nein .nein = .ja := by decide

/-- Vor dem 1. Jänner 2000 antwortet die Funktion nicht (§ 57 Abs 3 nicht gerechnet), verneint aber ohne Antrag. -/
theorem ehegAusspruchVor2000Offen :
    ausspruch61Abs2 ⟨1999, 12, 31⟩ true true .beiKlageOderSpaeter .ja .nein = .offen ∧
    ausspruch61Abs2 ⟨2000, 1, 1⟩ true true .beiKlageOderSpaeter .ja .nein = .ja ∧
    ausspruch61Abs2 ⟨1999, 12, 31⟩ true false .beiKlageOderSpaeter .ja .nein = .nein := by decide

end AustrianLawLean.EheG.Verschuldensausspruch
