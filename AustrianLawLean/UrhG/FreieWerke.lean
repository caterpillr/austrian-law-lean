import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Urheberrecht: Bearbeitungen, Sammelwerke, freie Werke, veröffentlicht und erschienen (§§ 5 bis 9 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 5 (`NOR12024406`), § 6 (`NOR12024407`),
§ 7 (`NOR12024408`), § 8 (`NOR12024409`), § 9 (`NOR12024410`).

Zitate:
* **§ 5 Abs 1 UrhG:** „Übersetzungen und andere Bearbeitungen werden, soweit sie eine eigentümliche geistige Schöpfung des Bearbeiters sind, unbeschadet des am
  bearbeiteten Werke bestehenden Urheberrechtes, wie Originalwerke geschützt.“
* **§ 5 Abs 2 UrhG:** „Die Benutzung eines Werkes bei der Schaffung eines anderen macht dieses nicht zur Bearbeitung, wenn es im Vergleich zu dem benutzten Werke
  ein selbständiges neues Werk darstellt.“
* **§ 6 UrhG:** „Sammlungen, die infolge der Zusammenstellung einzelner Beiträge zu einem einheitlichen Ganzen eine eigentümliche geistige Schöpfung darstellen,
  werden als Sammelwerke urheberrechtlich geschützt; die an den aufgenommenen Beiträgen etwa bestehenden Urheberrechte bleiben unberührt.“
* **§ 7 Abs 1 UrhG:** „Gesetze, Verordnungen, amtliche Erlässe, Bekanntmachungen und Entscheidungen sowie ausschließlich oder vorwiegend zum amtlichen Gebrauch
  hergestellte amtliche Werke der im § 2 Z 1 oder 3 bezeichneten Art genießen keinen urheberrechtlichen Schutz.“
* **§ 7 Abs 2 UrhG:** „Vom Bundesamt für Eich- und Vermessungswesen hergestellte oder bearbeitete (§ 5 Abs. 1) und zur Verbreitung (§ 16) bestimmte
  Landkartenwerke sind keine freien Werke.“
* **§ 8 UrhG:** „Ein Werk ist veröffentlicht, sobald es mit Einwilligung des Berechtigten der Öffentlichkeit zugänglich gemacht worden ist.“
* **§ 9 Abs 1 UrhG:** „Ein Werk ist erschienen, sobald es mit Einwilligung der Berechtigten der Öffentlichkeit dadurch zugänglich gemacht worden ist, daß
  Werkstücke in genügender Anzahl feilgehalten oder in Verkehr gebracht worden sind.“
* **§ 9 Abs 2 UrhG:** „Ein Werk, das innerhalb eines Zeitraumes von 30 Tagen im Inland und im Ausland erschienen ist, zählt zu dem im Inland erschienenen
  Werken.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §5" --gericht Justiz` (34 Rechtssätze, zehn geladen), § 6 (6), § 7 (4), § 8 (5), § 9 (keine verzeichnet). 4 Ob 115/09d im Volltext gelesen,
die übrigen als Rechtssatz.

* **RS0076413**, **RS0076406**, **RS0076521** (4 Ob 13/92 u. a.): Die Bearbeitung lässt das Original in seinem Wesen unberührt, gibt ihm aber eine neue eigentümliche
  Gestalt; bei der freien Benützung tritt das benützte Werk vollständig in den Hintergrund. **RS0076452**: selbständig jedenfalls, wenn nur Thema, Idee, Stoff oder
  Problemstellung übereinstimmen. **RS0076460**: verglichen wird der Gesamteindruck. Diese Abgrenzung ist die Wertung `selbstaendigNeu`.
* **RS0125380** (4 Ob 115/09d): Urheber des Originals und Bearbeiter dürfen die Bearbeitung nur mit Zustimmung des anderen verwerten, verfolgen Verletzungen aber
  jeder für sich (`AustrianLawLean.UrhG.Verwertungsrechte`).
* **RS0076563** (4 Ob 165/93), **RS0076574**: Beim Sammelwerk liegt die Eigentümlichkeit in Auswahl oder Anordnung; bloßes Aneinanderreihen nach äußeren
  Gesichtspunkten genügt nicht (Wertung `eigentuemlicheZusammenstellung`).
* **RS0076589** (4 Ob 306/86): Amtlich ist ein Werk nur, wenn es einer mit hoheitlichen Aufgaben betrauten Stelle zuzurechnen ist, die erkennbar den Inhalt
  verantwortet (Wertung `amtlich`). **RS0076583**: Das Gutachten eines nichtamtlichen Sachverständigen ist kein amtliches Werk. **RS0116296** (4 Ob 17/02g):
  § 7 ist auf das Leistungsschutzrecht an Datenbanken (§ 76c) nicht analog anzuwenden; der Satz „kein Werkschutz“ heißt nicht „frei“.
* **RS0105340** (4 Ob 2093/96i): Das Versenden an eine Person oder wenige Empfänger erreicht die Öffentlichkeit nicht. **RS0076653**: einige Kopien eines
  Gesetzentwurfs an Kollegen sind keine Veröffentlichung.

## Wortlautfragen

**§ 9 Abs 2, „innerhalb eines Zeitraumes von 30 Tagen“:**
* Art 3 Abs 4 der Berner Übereinkunft (Pariser Fassung, BGBl. Nr. 319/1982, im RIS gelesen) sagt für die gleichzeitige Veröffentlichung ‚innerhalb von dreißig Tagen
  seit der ersten Veröffentlichung‘: Ein Abstand von genau 30 Tagen liegt darin. `zaehltNachAbs2` liest § 9 Abs 2 ebenso (Lesart; Rechtsprechung ist keine
  verzeichnet) und bejaht bis 30 Tage Abstand, verneint ab 31.

## Annahmen

* „Im Inland erschienen“ nach Abs 2 setzt voraus, dass das Erscheinen je Ort nach Abs 1 geschehen ist (`erschienen`).

## Nicht modelliert

* Wann ein Beitrag Teil eines Sammelwerks ist; welche Rechte an Beiträgen bestehen (§ 38 ff, anderes Paket). Zu Landkarten: Ob ein nicht zur Verbreitung bestimmtes
  Kartenwerk ein amtliches Werk nach Abs 1 ist, hängt vom amtlichen Gebrauch ab (`freiesWerk`).
* § 6 zweiter Halbsatz: Die Rechte an den aufgenommenen Beiträgen bleiben neben dem Recht am Sammelwerk bestehen; daraus folgt keine eigene Rechtsfolge. Wer nur
  einen Beitrag übernimmt, braucht nicht schon deshalb die Erlaubnis des Sammelwerksherstellers (RS0076563: dessen Eigentümlichkeit liegt in Auswahl und Anordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5–9 UrhG, OGH RS0125380, RS0076589, RS0105340 | `urhg_gesetze_frei`, `urhg_vermessungskarten_nicht_frei`, `urhg_erschienen_ist_veroeffentlicht`, `urhg_einordnen_beispiele`

namespace AustrianLawLean.UrhG.FreieWerke

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)

/-- Wie eine Benutzung eines Werkes beim Schaffen eines anderen einzuordnen ist. -/
inductive Einordnung where
  /-- Abs 1: Bearbeitung mit eigenem Schutz (neben dem Original). -/
  | bearbeitungGeschuetzt
  /-- Bearbeitung ohne eigentümliche Schöpfung des Bearbeiters: kein eigener Urheberschutz. -/
  | bearbeitungOhneEigenschutz
  /-- Abs 2: selbständiges neues Werk (freie Benützung). -/
  | selbstaendigesWerk
  /-- Kein Werk benutzt. -/
  | keineBenutzung
  | offen
  deriving DecidableEq, Repr

/-- § 5: `benutztWerk`, `selbstaendigNeu` (Abs 2), `eigentuemlicheBearbeitung` (Abs 1). Ist offen, ob ein Werk benutzt wurde, kommt auch „keine Benutzung“ in
    Betracht: `offen`.
    @key 10001848/p5/abs1
    @key 10001848/p5/abs2 -/
def einordnen (benutztWerk selbstaendigNeu eigentuemlicheBearbeitung : Wertung) : Einordnung :=
  match benutztWerk, selbstaendigNeu, eigentuemlicheBearbeitung with
  | .nein, _, _ => .keineBenutzung
  | .offen, _, _ => .offen
  | .ja, .ja, _ => .selbstaendigesWerk
  | .ja, .nein, .ja => .bearbeitungGeschuetzt
  | .ja, .nein, .nein => .bearbeitungOhneEigenschutz
  | _, _, _ => .offen

theorem urhg_einordnen_beispiele :
    einordnen ja nein ja = .bearbeitungGeschuetzt ∧ einordnen ja nein nein = .bearbeitungOhneEigenschutz ∧ einordnen ja ja nein = .selbstaendigesWerk ∧
    einordnen offen ja offen = .offen ∧ einordnen nein ja ja = .keineBenutzung ∧ einordnen ja offen ja = .offen ∧
    einordnen ja nein offen = .offen ∧ einordnen offen nein ja = .offen := by decide

/-- § 6: Sammelwerk ist eine Sammlung von Beiträgen, die durch die Zusammenstellung ein einheitliches Ganzes und eine eigentümliche Schöpfung ist.
    @key 10001848/p6/t1 -/
def sammelwerk (einheitlichesGanzes eigentuemlicheZusammenstellung : Wertung) : Wertung :=
  und einheitlichesGanzes eigentuemlicheZusammenstellung

theorem urhg_sammelwerk_beispiele :
    sammelwerk ja ja = ja ∧ sammelwerk ja nein = nein ∧ sammelwerk nein ja = nein ∧ sammelwerk offen ja = offen := by decide

/-- Was vorliegt, wenn nach § 7 gefragt wird. -/
inductive Amtsgegenstand where
  /-- Gesetz, Verordnung, amtlicher Erlass, Bekanntmachung oder Entscheidung. -/
  | normOderEntscheidung
  /-- Werk der Art des § 2 Z 1 oder 3: `artNachP2`, ausschließlich oder vorwiegend `zumAmtlichenGebrauch` hergestellt, `amtlich` (RS0076589). -/
  | amtlichesWerk (artNachP2 zumAmtlichenGebrauch amtlich : Wertung)
  /-- Landkartenwerk des Bundesamts für Eich- und Vermessungswesen, hergestellt oder bearbeitet. -/
  | bevLandkarte (zurVerbreitungBestimmt zumAmtlichenGebrauch amtlich : Wertung)
  | sonstiges
  deriving DecidableEq, Repr

/-- § 7: Ist der Gegenstand frei von urheberrechtlichem Schutz? `nein` heißt nur: § 7 nimmt den Schutz nicht (andere Gründe, etwa fehlende Eigentümlichkeit, bleiben
    möglich); bei freien Werken können Leistungsschutzrechte (etwa an Datenbanken, RS0116296) bestehen.
    @key 10001848/p7/abs1
    @key 10001848/p7/abs2 -/
def freiesWerk : Amtsgegenstand → Wertung
  | .normOderEntscheidung => ja
  | .amtlichesWerk a g amt => und a (und g amt)
  | .bevLandkarte .ja _ _ => nein
  | .bevLandkarte .nein g amt => und g amt
  | .bevLandkarte .offen g amt => match und g amt with | .nein => nein | _ => offen
  | .sonstiges => nein

theorem urhg_gesetze_frei : freiesWerk .normOderEntscheidung = ja := rfl

theorem urhg_vermessungskarten_nicht_frei (g amt : Wertung) : freiesWerk (.bevLandkarte ja g amt) = nein := rfl

theorem urhg_freiesWerk_beispiele :
    freiesWerk (.amtlichesWerk ja ja ja) = ja ∧ freiesWerk (.amtlichesWerk nein ja ja) = nein ∧ freiesWerk (.amtlichesWerk ja nein ja) = nein ∧
    freiesWerk (.amtlichesWerk ja ja nein) = nein ∧ freiesWerk (.amtlichesWerk ja ja offen) = offen ∧ freiesWerk (.bevLandkarte nein ja ja) = ja ∧
    freiesWerk (.bevLandkarte nein nein ja) = nein ∧ freiesWerk (.bevLandkarte offen ja ja) = offen ∧ freiesWerk (.bevLandkarte offen nein ja) = nein ∧
    freiesWerk .sonstiges = nein := by decide

/-- § 8: Veröffentlicht ist ein Werk, sobald es mit Einwilligung des Berechtigten der Öffentlichkeit zugänglich gemacht worden ist (RS0105340: nicht an wenige Empfänger).
    @key 10001848/p8/t1 -/
def veroeffentlicht (einwilligung oeffentlichZugaenglich : Wertung) : Wertung := und einwilligung oeffentlichZugaenglich

/-- § 9 Abs 1: Erschienen ist ein Werk, sobald es mit Einwilligung der Öffentlichkeit dadurch zugänglich gemacht worden ist, dass Werkstücke in genügender Anzahl
    feilgehalten oder in Verkehr gebracht worden sind.
    @key 10001848/p9/abs1 -/
def erschienen (einwilligung oeffentlichZugaenglich werkstueckeFeilgehaltenOderInVerkehr genuegendeAnzahl : Wertung) : Wertung :=
  und (veroeffentlicht einwilligung oeffentlichZugaenglich) (und werkstueckeFeilgehaltenOderInVerkehr genuegendeAnzahl)

/-- Wer erschienen ist, ist veröffentlicht. -/
theorem urhg_erschienen_ist_veroeffentlicht (e o w g : Wertung) (h : erschienen e o w g = ja) : veroeffentlicht e o = ja := by
  revert h; cases e <;> cases o <;> cases w <;> cases g <;> decide

theorem urhg_veroeffentlicht_beispiele :
    veroeffentlicht ja ja = ja ∧ veroeffentlicht nein ja = nein ∧ veroeffentlicht ja nein = nein ∧ veroeffentlicht ja offen = offen ∧
    erschienen ja ja ja ja = ja ∧ erschienen ja ja nein ja = nein ∧ erschienen ja ja ja nein = nein ∧ erschienen nein ja ja ja = nein ∧
    erschienen ja ja ja offen = offen := by decide

/-- § 9 Abs 2: Zählt ein im Inland und im Ausland erschienenes Werk (Daten der beiden Erscheinen) nach Abs 2 zu den im Inland erschienenen? `nein` heißt nur:
    nicht auf Grund dieser Regel.
    @key 10001848/p9/abs2 -/
def zaehltNachAbs2 (inland ausland : Datum) : Wertung :=
  let abstand := (inland.toTag - ausland.toTag) + (ausland.toTag - inland.toTag)
  if abstand ≤ 30 then ja else nein

theorem urhg_dreissig_tage :
    zaehltNachAbs2 ⟨2027, 1, 30⟩ ⟨2027, 1, 1⟩ = ja ∧ zaehltNachAbs2 ⟨2027, 1, 1⟩ ⟨2027, 1, 30⟩ = ja ∧ zaehltNachAbs2 ⟨2027, 1, 31⟩ ⟨2027, 1, 1⟩ = ja ∧
    zaehltNachAbs2 ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = ja ∧ zaehltNachAbs2 ⟨2027, 2, 1⟩ ⟨2027, 1, 1⟩ = nein ∧ zaehltNachAbs2 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = nein ∧
    zaehltNachAbs2 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = ja := by decide +kernel

end AustrianLawLean.UrhG.FreieWerke
