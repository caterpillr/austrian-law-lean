import AustrianLawLean.Flurverfassung.Plan
import AustrianLawLean.KtnFLG.Flurbereinigung

/-!
# Burgenländisches Flurverfassungs-Landesgesetz: Weingarten- und Waldzusammenlegung, Flurbereinigung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungs-Landesgesetz (Burgenland; Gesetzesnummer 10000082), Gesamtfassung abgerufen am 26. Dezember 2026,
CC BY 4.0.
Fassung: § 33 (`LBG40003786`), § 35 (`LBG12001434`), § 37 (`LBG12001436`), § 38 (`LBG12001437`), § 40 (`LBG12001439`), § 41 (`LBG12001440`),
§ 42 (`LBG12001441`), § 43 (`LBG12001442`), § 44 (`LBG40009658`), § 45 (`LBG40009659`).

Wortlaut (Auszug):

* § 33 Abs 2: „Zur Erzielung einer zweckmäßigen Flureinteilung und zur Herstellung gemeinsamer Anlagen können auch außerhalb von
  Weinbaufluren liegende Grundstücke im unbedingt notwendigen Ausmaß einbezogen werden.“
* § 35 Abs 1 Satz 1: „Jeder Partei gebührt außer dem ihr gemäß §§ 20 ff zustehenden Anspruch der Ersatz ihrer Rebanlagen (§ 34
  Abs. 2).“
* § 38 Satz 2: „Ausnahmen von verfügten Nutzungsbeschränkungen können nur aus wichtigen Gründen des Forstschutzes bewilligt
  werden.“
* § 40 Abs 2: „Alle übrigen Grundstücke sind nach dem Verkehrswert zu schätzen.“
* § 42 Abs 2 Satz 1: „Das Flächenausmaß des Wirtschaftswaldes darf durch das Zusammenlegungsverfahren nur mit Zustimmung der
  Partei um mehr als 50 von Hundert geändert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Stammfassung in Kraft seit 22. Oktober 1970. §§ 35, 37, 38 und 41 bis 43 haben nach RIS eine Fassung. § 33 Abs 2 (Grundstücke
außerhalb der Weinbaufluren) steht erst seit 8. September 1979 im Text (LGBl. Nr. 55/1979); für frühere Stichtage antwortet
`ausserhalbEinbeziehbar` mit `offen`. § 44 hatte bis 7. September 1979 (`LBG12001443`) eine zusätzliche Ziffer über die
Berufung; die hier modellierten Regeln standen auch damals (mit anderer Zählung). § 45 (Fassung seit 9. Juli 1996) unterscheidet
sich von der früheren (`LBG12006084`) nur im Zitat des AVG. Vor dem 22. Oktober 1970 geben die Funktionen `none` oder `offen`.

## Rechtsprechung

Am 28. Dezember 2026 beim VwGH nach `FlVfLG Bgld 1970` gesucht (Rechtssätze): § 42: 0 Treffer, § 43: 2, § 44: 0, § 45: 2.

* VwGH 92/07/0143, 22. September 1992 (§§ 43, 45): Zur ‚Aufhebung‘ einer Miteigentumsgemeinschaft durch Kauf der Anteile; die Regeln dieses Moduls berührt das nicht.
* VwGH 2003/16/0036, 25. März 2004 (§ 45 Abs 2): Veranlasst die Agrarbehörde die Durchführung eines Flurbereinigungsübereinkommens
  von Amts wegen, ist das keine Eingabe, für die Gerichtsgebühr nach TP 9 lit a GGG anfällt. Die Gebühr ist nicht modelliert.

## Lesarten

* **Ausnahmen von Nutzungsbeschränkungen:** „nur aus wichtigen Gründen des Forstschutzes“: ein anderer Grund genügt nicht.
* **Feststellungsbescheid im Grundbuch vorausgesetzt:** Dass die Behörde die Einigung nach § 45 Abs 1 festgestellt hat, ist keine Eingabe.
* **Rebersatz je Teil:** § 35 Abs 1 lässt den Ersatz teilen (‚soweit‘); die Funktion antwortet für den Teil, für den gefragt wird.
* **Außerhalb der Weinbaufluren:** ‚Flureinteilung und zur Herstellung gemeinsamer Anlagen‘ führt das Modell als ‚oder‘.
* **Unbedingt notwendiges Ausmaß:** Die Notwendigkeit ist eine Wertung; das Modell prüft die Lage der Grundstücke nur über die Eingabe.

## Zweifel

* **Ziele des § 1:** VwGH 2006/07/0063, 27. November 2008, verlangt, bei der Flurbereinigung die Ziele des § 1 mit zu berücksichtigen.
  Die Entscheidung betrifft das Kärntner Gesetz. Dass Gleiches im Burgenland gilt, ist eine Lesart, gestützt auf § 45 Abs 4.

## Befunde

* **Nur Forstschutz (`nur_forstschutz`):** Im Burgenland rechtfertigt allein der Forstschutz eine Ausnahme.
* **Grundbuch ohne Nachweis (`grundbuch_ohne_nachweis`):** Nach dem Wortlaut des Flurverfassungsgesetzes veranlasst das Burgenland die Durchführung von Amts wegen, ohne einen
  Nachweis der Einwilligung der Buchberechtigten zu verlangen; Kärnten verlangt ihn.

## Nicht modelliert

* § 45 Abs 1 Satz 2 (von sonst vorgesehenen Bescheiden kann abgesehen werden).
* § 32 und § 36 (sinngemäße Anwendung des 1. Abschnitts) als Verweise; § 34 (Bewertung außerhalb der Weinbaufluren nach § 12,
  Rebanlagen nach dem Ertragswert); § 35 Abs 1 Satz 2 außer der Reihenfolge Zuweisung vor Geld; § 37 nur als Eingabe.
* § 39 (Grenzfeststellung wie in Kärnten, mangels Einvernehmens nach § 88 Abs 2).
* § 40 Abs 1 (Waldwert, amtliche Einschätzung).
* § 42 Abs 1 (Abfindungsanspruch nach § 40) und Abs 3 (Ausgleich in Holz möglich).
* § 37 (Waldgebiet) und § 38 Satz 1 (Befugnis zu Nutzungsbeschränkungen).
* Was die Ziele des § 1 im Einzelnen verlangen (Eingabe `zieleBeruecksichtigt`).
* § 44 Z 1 bis 7 (Einleitung, Bezeichnung, Gemeinschaft, Vollversammlung statt Ausschuss, entfallende Pläne, Flurbereinigungsplan).
* § 45 Abs 2 Satz 1 (Mitteilung an das Finanzamt), Abs 3 (keine Genehmigung nach Landesgesetzen) und Abs 4 (Nichtigkeitsdrohung).
* Übergangsbestimmungen: nicht untersucht für anhängige Verfahren.
-/

-- Modultabelle: §§ 33, 35, 38, 41, 42 Abs 2, 43 und 45 Bgld. FLG (Weingarten- und Waldzusammenlegung, Flurbereinigung) | `nur_forstschutz`, `grundbuch_ohne_nachweis`

namespace AustrianLawLean.BgldFLG.Flurbereinigung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Plan

/-- Die Fassung mit dem Inkrafttreten `ab` gilt am Stichtag. -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-- Geltungsbeginn der hier verwendeten Fassungen. -/
def inKraft : Datum := ⟨1970, 10, 22⟩

/-! ## § 33 und § 35: Weingartenzusammenlegung -/

/-- § 33 Abs 2: Darf ein Grundstück außerhalb der Weinbaufluren einbezogen werden? Nur zur zweckmäßigen Einteilung oder für
gemeinsame Anlagen und nur im unbedingt notwendigen Ausmaß. `offen` vor dem 8. September 1979: Die Stammfassung regelt das
nicht. -/
def ausserhalbEinbeziehbar (stichtag : Datum) (dientEinteilungOderAnlagen unbedingtNotwendig : Wertung) : Wertung :=
  if gilt ⟨1979, 9, 8⟩ stichtag then dientEinteilungOderAnlagen.und unbedingtNotwendig else .offen

example : ausserhalbEinbeziehbar ⟨1979, 9, 7⟩ .ja .ja = .offen ∧ ausserhalbEinbeziehbar ⟨1979, 9, 8⟩ .ja .ja = .ja := by
  decide

example : ausserhalbEinbeziehbar ⟨2026, 12, 28⟩ .ja .nein = .nein ∧ ausserhalbEinbeziehbar ⟨2026, 12, 28⟩ .ja .ja = .ja := by
  decide

/-- Wie der Ersatz der Rebanlagen erfolgt. -/
inductive Rebersatz where
  /-- Durch Zuweisung von Grundabfindungen mit Rebanlagen. -/
  | rebanlagen
  /-- Durch Geldausgleichung. -/
  | geld
  /-- Ob die Zuweisung tunlich und mit den Zielen vereinbar ist, steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 1 Sätze 2 und 3: Zuweisung von Rebanlagen, soweit tunlich und vereinbar, sonst Geld; die Antwort gilt für den Teil, für den gefragt wird. -/
def rebersatz (stichtag : Datum) (tunlichUndVereinbar : Wertung) : Option Rebersatz :=
  if gilt inKraft stichtag then
    some (match tunlichUndVereinbar with | .ja => .rebanlagen | .nein => .geld | .offen => .offen)
  else none

example : rebersatz ⟨2026, 12, 28⟩ .ja = some .rebanlagen ∧ rebersatz ⟨2026, 12, 28⟩ .nein = some .geld := by decide

/-! ## § 37 bis § 42: Waldgrundstücke -/

/-- § 38 Satz 2: Ausnahmen nur aus wichtigen Gründen des Forstschutzes; `andererWichtigerGrund` ändert nichts. `nein` ohne Grund des Forstschutzes, sonst `offen` (nur notwendige Bedingung). -/
def ausnahmeBewilligbar (stichtag : Datum) (forstschutzWichtig _andererWichtigerGrund : Wertung) : Wertung :=
  if gilt inKraft stichtag then (match forstschutzWichtig with | .nein => .nein | _ => .offen) else .offen

/-- Ein anderer Grund ändert am Ergebnis nichts. -/
theorem andere_gruende_unerheblich (d : Datum) (f w w' : Wertung) : ausnahmeBewilligbar d f w = ausnahmeBewilligbar d f w' := rfl

/-- Ein anderer Grund ohne Forstschutz genügt nie, anders als in Kärnten. -/
theorem nur_forstschutz (d : Datum) (w : Wertung) (h : gilt inKraft d = true) : ausnahmeBewilligbar d .nein w = .nein := by
  simp [ausnahmeBewilligbar, h]

example : ausnahmeBewilligbar ⟨2026, 12, 28⟩ .nein .ja = .nein ∧
    KtnFLG.Flurbereinigung.ausnahmeBewilligbar ⟨2026, 12, 28⟩ .nein .ja = .offen := by decide

/-- § 41: Maßstab der Aufbringung für gemeinsame Anlagen und Maßnahmen. -/
def aufbringungsmassstab (stichtag : Datum) (uebereinkommen vorschuss einteilungSteht : Bool) : Option Massstab :=
  if gilt inKraft stichtag then some (massstab uebereinkommen vorschuss einteilungSteht) else none

example : aufbringungsmassstab ⟨2026, 12, 28⟩ false false true = some .vorteileAbfindungen := by decide

/-- § 42 Abs 2: Darf das Flächenausmaß des Wirtschaftswaldes so geändert werden? (Flächen in Quadratmetern.) -/
def wirtschaftswaldAenderung (stichtag : Datum) (alt neu : Nat) (zustimmung : Bool) : Option Bool :=
  if gilt inKraft stichtag then waldaenderungZulaessig alt neu zustimmung else none

example : wirtschaftswaldAenderung ⟨2026, 12, 28⟩ 10000 15000 false = some true ∧
    wirtschaftswaldAenderung ⟨2026, 12, 28⟩ 10000 15001 false = some false := by decide

/-! ## § 43 bis § 45: Flurbereinigung -/

/-- § 43: Kommt ein Flurbereinigungsverfahren an Stelle der Zusammenlegung in Betracht? `zieleBeruecksichtigt`: Die Ziele des § 1 sind
mit zu berücksichtigen (Lesart, siehe ‚Zweifel‘; § 45 Abs 4 bedroht Bescheide, die ihnen widersprechen, mit Nichtigkeit). -/
def flurbereinigung (stichtag : Datum) (v : Vorhaben) (zieleBeruecksichtigt : Wertung) : Wertung :=
  if gilt inKraft stichtag then (flurbereinigungMoeglich v).und zieleBeruecksichtigt else .offen

example : flurbereinigung ⟨2026, 12, 28⟩ { musterVorhaben with begleitetMassnahmen := .ja } .ja = .ja := by decide
example : flurbereinigung ⟨2026, 12, 28⟩ { musterVorhaben with begleitetMassnahmen := .ja } .offen = .offen := by decide
example : flurbereinigung ⟨1970, 10, 21⟩ { musterVorhaben with begleitetMassnahmen := .ja } .ja = .offen ∧
    flurbereinigung ⟨1970, 10, 22⟩ { musterVorhaben with begleitetMassnahmen := .ja } .ja = .ja := by decide

/-- § 45 Abs 1 Satz 1. -/
def grundlage (stichtag : Datum) (e : Einigung) (erforderlichFestgestellt : Bool) : Option Bool :=
  if gilt inKraft stichtag then some (zugrundeZuLegen e erforderlichFestgestellt) else none

/-- § 45 Abs 2 Satz 2: Die Behörde veranlasst die Durchführung der Flurbereinigungsübereinkommen im Grundbuch von Amts wegen;
ein Nachweis der Einwilligung der Buchberechtigten ist hier nicht verlangt. `none` für Verträge (dafür ordnet der Satz nichts an)
und vor dem Geltungsbeginn. -/
def grundbuchVeranlassen (stichtag : Datum) (e : Einigung) (_einwilligungNachgewiesen : Bool) : Option Bool :=
  if gilt inKraft stichtag && decide (e = .niederschriftBehoerde) then some true else none

/-- Der Nachweis der Einwilligung ändert nichts. -/
theorem nachweis_unerheblich (d : Datum) (e : Einigung) (n m : Bool) : grundbuchVeranlassen d e n = grundbuchVeranlassen d e m := rfl

/-- Ohne Nachweis: im Burgenland ordnet der Text die Veranlassung an, in Kärnten nichts. -/
theorem grundbuch_ohne_nachweis :
    grundbuchVeranlassen ⟨2026, 12, 28⟩ .niederschriftBehoerde false = some true ∧
      KtnFLG.Flurbereinigung.grundbuchHandlung ⟨2026, 12, 28⟩ .niederschriftBehoerde false false .nein = some .nichtGeregelt := by
  decide

example : grundlage ⟨2026, 12, 28⟩ .niederschriftBehoerde true = some true ∧
    grundbuchVeranlassen ⟨2026, 12, 28⟩ .vertragVerbuecherungsfaehig true = none := by decide

end AustrianLawLean.BgldFLG.Flurbereinigung
