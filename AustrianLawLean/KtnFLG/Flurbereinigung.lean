import AustrianLawLean.Flurverfassung.Plan

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979: Waldzusammenlegung und Flurbereinigung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer 10000074), Gesamtfassung abgerufen am
26. Dezember 2026, CC BY 4.0.
Fassung: § 38 (`LKT12000587`), § 39 (`LKT12000588`), § 40 (`LKT12000589`), § 41 (`LKT12000590`), § 42 (`LKT12000591`),
§ 43 (`LKT12000592`), § 44 (`LKT12000593`), § 45 (`LKT40009037`), § 46 (`LKT40009038`).

Wortlaut (Auszug):

* § 41 Satz 2: „Ausnahmen von verfügten Nutzungsbeschränkungen dürfen nur aus wichtigen Gründen, insbesondere aus Gründen des
  Forstschutzes, bewilligt werden.“
* § 43 Abs 2 Satz 1: „Das Flächenausmaß des Wirtschaftswaldes darf durch das Zusammenlegungsverfahren nur mit Zustimmung der
  Partei um mehr als 50 v. H. geändert werden.“
* § 46 Abs 3 Satz 2: „Bei Tauschverträgen hat die Agrarbehörde die fehlende Einwilligung durch Bescheid zu ersetzen, wenn sich
  aus der beabsichtigten Übertragung kein erheblicher nachteil für die bücherlich Berechtigten ergibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 38 bis 44 nach RIS in Kraft seit 8. August 1979, je eine Fassung; §§ 45 und 46 in der geltenden Fassung seit 1. Jänner 2014
(LGBl. Nr. 85/2013). Die Fassungen 1979 bis 2013 (`LKT12000594`, `LKT12000595`) sind gelesen: Sie unterscheiden sich nur in den
Bezeichnungen (‚Einleitungsbescheid‘ statt ‚Entscheidung‘, ‚Behörde‘ statt ‚Agrarbehörde‘, ‚Bescheid‘ statt ‚rechtskräftige
Entscheidungen‘ bei der Mitteilung an das Finanzamt), nicht in den hier modellierten Regeln. Die Funktionen antworten daher ab
8. August 1979 gleich, davor `none` oder `offen`.

## Rechtsprechung

Am 28. Dezember 2026 beim VwGH nach `FlVfLG Krnt 1979` gesucht (Rechtssätze): § 43: 0 Treffer, § 44: 35, § 45: 20, § 46: 30.
Gelesen sind die folgenden, die übrigen nicht:

* VwGH 2009/07/0062, 17. Februar 2011: »Erforderlich zur Durchführung der Flurbereinigung ist ein Vertrag nur dann, wenn er den
  Bestimmungen über die Flurbereinigung, insbesondere deren Zielsetzungen entspricht.« Das ist der Maßstab der Feststellung,
  die `grundlage` als Eingabe nimmt.
* VwGH 2010/07/0165, 24. Mai 2012: »Ein Mangel in der Agrarstruktur iSd Krnt FlVfLG 1979 liegt nur dann vor, wenn durch ihn die
  Bewirtschaftung des Altbesitzes behindert wird« (Maßstab für ‚erforderlich‘; nicht Teil von `flurbereinigung`).
* VwGH 2011/07/0150, 10. November 2011: Ein Erwerbsvorgang kann in einen anerkannten und einen nicht anerkannten Teil zerlegt
  werden; `grundlage` entscheidet je Einigung und bildet die Zerlegung nicht ab.

## Lesarten

* **Ausnahmen von Nutzungsbeschränkungen:** Der Forstschutz ist ein Beispiel für einen wichtigen Grund, nicht der einzige.
* **Feststellungsbescheid im Grundbuch vorausgesetzt:** Dass die Behörde die Einigung nach Abs 1 als erforderlich festgestellt hat, ist keine Eingabe der Grundbuchfunktionen, sondern vorausgesetzt.
* **Flurbereinigungsübereinkommen im Grundbuch:** Der Text ordnet die Veranlassung an, „wenn die Eigentümer die Einwilligung der
  bücherlich Berechtigten in die lastenfreie Abschreibung der Grundstücke nachweisen“; ohne Nachweis sagt er, außer für den
  Tausch, nichts. Für einen Flurbereinigungsvertrag, der kein Tausch ist, ordnet Abs 3 nichts an.

## Befunde

* **Mehr als Forstschutz (`ausnahme_aus_anderem_grund`):** Kärnten schließt keinen wichtigen Grund aus, das Burgenland alle außer dem
  Forstschutz (`BgldFLG.Flurbereinigung.ausnahmeBewilligbar`).

## Nicht modelliert

* § 46 Abs 1 Satz 2 (von sonst vorgesehenen Bescheiden kann abgesehen werden).
* Mangel in der Agrarstruktur als Voraussetzung (VwGH 2010/07/0165).
* § 38 (der 2. Abschnitt gilt für Gebiete überwiegend aus Waldgrundstücken): eine Tatsache ohne eigene Rechnung.
* § 45 Z 1, 2, 3 und 5 (Einleitung mit Bescheid, Bezeichnung der Grundstücke, Gemeinschaft und Organe, Flurbereinigungsplan) und
  Z 4 (gesonderte Pläne können entfallen).
* § 46 Abs 4 (keine Genehmigung nach anderen Landesgesetzen) und Abs 5 (Nichtigkeitsdrohung bei Widerspruch zu § 1).
* § 39 Vermessung und Lageplan als Schritte.
* § 40 Abs 1 Satz 2 (Grundsätze der Waldwertrechnung), Abs 2 (Verweis auf §§ 16 und 17).
* § 43 Abs 1 (Abfindungsanspruch nach dem Waldwert: Verweis auf § 25) und Abs 3 (Ausgleich in Holz möglich).
* § 46 Abs 2 (Mitteilung an das Finanzamt, ohne Frist).
* Übergangsbestimmungen: nicht untersucht für anhängige Verfahren.
-/

-- Modultabelle: §§ 39, 41 bis 44 und 46 K-FLG (Waldzusammenlegung, Wirtschaftswald, Flurbereinigung, Verträge und Übereinkommen) | `ausnahme_aus_anderem_grund`, `zustimmung_grenze`

namespace AustrianLawLean.KtnFLG.Flurbereinigung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Plan

/-- Die Fassung mit dem Inkrafttreten `ab` gilt am Stichtag. -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-- Geltungsbeginn der hier verwendeten Fassungen. -/
def inKraft : Datum := ⟨1979, 8, 8⟩

/-! ## § 38 bis § 43: Waldgrundstücke -/

/-- Wie Grundstücksgrenzen für das Verfahren festgestellt werden. -/
inductive Grenzfeststellung where
  /-- Es besteht ein Grenzkataster. -/
  | grenzkataster
  /-- Feststellung nicht erforderlich. -/
  | nichtErforderlich
  /-- Im Einvernehmen mit den Parteien. -/
  | einvernehmen
  /-- Mangels Einvernehmens nach § 14 Abs 3. -/
  | nachParagraph14
  deriving DecidableEq, Repr

/-- § 39: `none` vor dem Geltungsbeginn. -/
def grenzfeststellung (stichtag : Datum) (grenzkataster erforderlich einvernehmen : Bool) : Option Grenzfeststellung :=
  if gilt inKraft stichtag then
    some (if grenzkataster then .grenzkataster else if !erforderlich then .nichtErforderlich
      else if einvernehmen then .einvernehmen else .nachParagraph14)
  else none

example : grenzfeststellung ⟨2026, 12, 28⟩ true true false = some .grenzkataster ∧
    grenzfeststellung ⟨2026, 12, 28⟩ false false false = some .nichtErforderlich ∧
    grenzfeststellung ⟨2026, 12, 28⟩ false true true = some .einvernehmen ∧
    grenzfeststellung ⟨2026, 12, 28⟩ false true false = some .nachParagraph14 := by decide

/-- § 41 Satz 2: Eine Ausnahme von einer Nutzungsbeschränkung darf nur aus wichtigen Gründen bewilligt werden. `forstschutz`
ist einer davon; `andererWichtigerGrund` die Wertung über einen anderen. `nein`, wenn kein Grund vorliegt; sonst `offen`,
weil der Satz nur eine notwendige Bedingung nennt. -/
def ausnahmeBewilligbar (stichtag : Datum) (forstschutz andererWichtigerGrund : Wertung) : Wertung :=
  if gilt inKraft stichtag then (match forstschutz.oder andererWichtigerGrund with | .nein => .nein | _ => .offen) else .offen

/-- Ein anderer wichtiger Grund schließt die Ausnahme in Kärnten nicht aus, auch ohne Forstschutz. -/
theorem ausnahme_aus_anderem_grund : ausnahmeBewilligbar ⟨2026, 12, 28⟩ .nein .ja = .offen := by decide

example : ausnahmeBewilligbar ⟨2026, 12, 28⟩ .nein .nein = .nein ∧ ausnahmeBewilligbar ⟨2026, 12, 28⟩ .ja .nein = .offen := by decide

/-- § 42: Maßstab der Aufbringung für gemeinsame Anlagen und Maßnahmen. -/
def aufbringungsmassstab (stichtag : Datum) (uebereinkommen vorschuss einteilungSteht : Bool) : Option Massstab :=
  if gilt inKraft stichtag then some (massstab uebereinkommen vorschuss einteilungSteht) else none

example : aufbringungsmassstab ⟨2026, 12, 28⟩ false true false = some .vorteileAlteGrundstuecke := by decide

/-- § 43 Abs 2: Darf das Flächenausmaß des Wirtschaftswaldes so geändert werden? (Flächen in Quadratmetern.) -/
def wirtschaftswaldAenderung (stichtag : Datum) (alt neu : Nat) (zustimmung : Bool) : Option Bool :=
  if gilt inKraft stichtag then waldaenderungZulaessig alt neu zustimmung else none

/-- § 43 Abs 2 Satz 2: Wirtschaftswald ist Wald ohne besondere forstrechtliche Beschränkungen, der nicht Waldboden außer Ertrag
ist. -/
def istWirtschaftswald (wald besondereForstrechtlicheBeschraenkung ausserErtrag : Bool) : Bool :=
  wald && !besondereForstrechtlicheBeschraenkung && !ausserErtrag

example : wirtschaftswaldAenderung ⟨2026, 12, 28⟩ 10000 4999 false = some false ∧
    wirtschaftswaldAenderung ⟨2026, 12, 28⟩ 10000 5000 false = some true ∧
    istWirtschaftswald true true false = false ∧ istWirtschaftswald true false false = true := by decide

/-! ## § 44 und § 45: Flurbereinigung -/

/-- § 44: Kommt ein Flurbereinigungsverfahren an Stelle der Zusammenlegung in Betracht? `zieleBeruecksichtigt`: Die Ziele des § 1 sind mit zu berücksichtigen (VwGH 2006/07/0063, 27. November 2008). Ein Mangel in der Agrarstruktur (VwGH 2010/07/0165) wird nicht geprüft. -/
def flurbereinigung (stichtag : Datum) (v : Vorhaben) (zieleBeruecksichtigt : Wertung) : Wertung :=
  if gilt inKraft stichtag then (flurbereinigungMoeglich v).und zieleBeruecksichtigt else .offen

example : flurbereinigung ⟨2026, 12, 28⟩ { musterVorhaben with zwischenloesung := .ja } .ja = .ja := by decide

/-! ## § 46: Verträge und Übereinkommen -/

/-- § 46 Abs 1 Satz 1: Ist die Einigung dem Verfahren zugrunde zu legen? -/
def grundlage (stichtag : Datum) (e : Einigung) (erforderlichFestgestellt : Bool) : Option Bool :=
  if gilt inKraft stichtag then some (zugrundeZuLegen e erforderlichFestgestellt) else none

example : grundlage ⟨2026, 12, 28⟩ .vertragVerbuecherungsfaehig true = some true ∧
    grundlage ⟨2026, 12, 28⟩ .sonstige true = some false := by decide

/-- § 46 Abs 3: Was die Behörde mit dem Grundbuch zu tun hat. -/
inductive Grundbuch where
  /-- Von Amts wegen veranlassen: Übereinkommen, Einwilligung der bücherlich Berechtigten nachgewiesen. -/
  | veranlassen
  /-- Die fehlende Einwilligung durch Bescheid ersetzen (nur bei Tauschverträgen). -/
  | einwilligungErsetzen
  /-- Ob ein erheblicher Nachteil droht, steht nicht fest. -/
  | offen
  /-- Für diesen Fall ordnet der Text keine Veranlassung an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 46 Abs 3: Satz 1 ordnet die Veranlassung für Flurbereinigungsübereinkommen (`niederschriftBehoerde`) an, deren Eigentümer
die Einwilligung in die lastenfreie Abschreibung nachweisen; Satz 2 die Ersetzung der fehlenden Einwilligung bei Tauschverträgen
ohne erheblichen Nachteil. `none` vor dem Geltungsbeginn. -/
def grundbuchHandlung (stichtag : Datum) (e : Einigung) (einwilligungNachgewiesen tauschvertrag : Bool)
    (erheblicherNachteil : Wertung) : Option Grundbuch :=
  if gilt inKraft stichtag then
    some (if einwilligungNachgewiesen then (if e = .niederschriftBehoerde then .veranlassen else .nichtGeregelt)
      else if tauschvertrag && decide (e ≠ .sonstige) then
        match erheblicherNachteil with | .nein => .einwilligungErsetzen | .ja => .nichtGeregelt | .offen => .offen
      else .nichtGeregelt)
  else none

/-- Nur beim Tausch ohne nachgewiesene Einwilligung und ohne erheblichen Nachteil ersetzt ein Bescheid die Einwilligung. -/
theorem ersetzen_nur_beim_tausch_ohne_nachteil (d : Datum) (e : Einigung) (n t : Bool) (w : Wertung)
    (h : grundbuchHandlung d e n t w = some .einwilligungErsetzen) : t = true ∧ w = .nein ∧ n = false := by
  cases e <;> cases n <;> cases t <;> cases w <;> simp [grundbuchHandlung] at h ⊢

example : grundbuchHandlung ⟨2026, 12, 28⟩ .vertragVerbuecherungsfaehig false true .nein = some .einwilligungErsetzen ∧
    grundbuchHandlung ⟨2026, 12, 28⟩ .vertragVerbuecherungsfaehig false true .ja = some .nichtGeregelt ∧
    grundbuchHandlung ⟨2026, 12, 28⟩ .niederschriftBehoerde false false .nein = some .nichtGeregelt ∧
    grundbuchHandlung ⟨2026, 12, 28⟩ .niederschriftBehoerde true false .ja = some .veranlassen ∧
    grundbuchHandlung ⟨2026, 12, 28⟩ .vertragVerbuecherungsfaehig true false .ja = some .nichtGeregelt := by decide

/-! ## Rechtsprechung zur Erforderlichkeit -/

/-- VwGH 2009/07/0062 (ECLI:AT:VWGH:2011:2009070062.X01) zu § 46 Abs 1: Erforderlich ist ein Vertrag »nur dann, wenn er den
Bestimmungen über die Flurbereinigung, insbesondere deren Zielsetzungen entspricht«. Das ist eine notwendige Bedingung: Fehlt
sie, `nein`; sonst bleibt die Erforderlichkeit `offen`. -/
def vertragErforderlich (entsprichtBestimmungen : Wertung) : Wertung :=
  match entsprichtBestimmungen with
  | .nein => .nein
  | _ => .offen

/-- Rechtsprechungssatz: Ein Vertrag, der den Zielen der Flurbereinigung nicht entspricht, ist nicht erforderlich, und auch die
Übereinstimmung allein macht ihn noch nicht erforderlich. -/
theorem entsprechen_notwendig_nicht_hinreichend : vertragErforderlich .nein = .nein ∧ vertragErforderlich .ja = .offen := by
  decide

end AustrianLawLean.KtnFLG.Flurbereinigung
