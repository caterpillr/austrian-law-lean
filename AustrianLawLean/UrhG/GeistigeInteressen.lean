import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: Schutz der Urheberschaft, Urheberbezeichnung, Werkschutz (§§ 19 bis 21 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 19 (`NOR12024420`), § 20 (`NOR12024421`),
§ 21 (`NOR12024422`).

Zitate:
* **§ 19 Abs 1 Satz 1 UrhG:** „Wird die Urheberschaft an einem Werke bestritten oder wird das Werk einem anderen als seinem Schöpfer zugeschrieben, so ist dieser
  berechtigt, die Urheberschaft für sich in Anspruch zu nehmen.“
* **§ 19 Abs 2 UrhG:** „Ein Verzicht auf dieses Recht ist unwirksam.“
* **§ 20 Abs 1 UrhG:** „Der Urheber bestimmt, ob und mit welcher Urheberbezeichnung das Werk zu versehen ist.“
* **§ 20 Abs 2 UrhG:** „Eine Bearbeitung darf mit der Urheberbezeichnung nicht auf eine Art versehen werden, die der Bearbeitung den Anschein eines Originalwerkes
  gibt.“
* **§ 21 Abs 1 Satz 1 UrhG:** „so dürfen auch von dem zu einer solchen Werknutzung Berechtigten an dem Werke selbst, an dessen Titel oder an der Urheberbezeichnung
  keine Kürzungen, Zusätze oder andere Änderungen vorgenommen werden, soweit nicht der Urheber einwilligt oder das Gesetz die Änderung zuläßt.“
* **§ 21 Abs 3 UrhG:** „Die Erteilung der Einwilligung zu nicht näher bezeichneten Änderungen hindert den Urheber nicht, sich Entstellungen, Verstümmelungen und
  anderen Änderungen des Werkes zu widersetzen, die seine geistigen Interessen am Werke schwer beeinträchtigen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §19" --gericht Justiz` (3 Rechtssätze), § 20 (8), § 21 (19, zehn geladen); als Rechtssätze gelesen.

* **RS0116163** (4 Ob 293/01v, Volltext): »Das Recht auf Namensnennung ist verzichtbar.« Branchenübliches Verschweigen des Namens macht noch keinen Verzicht.
* **RS0116597** (4 Ob 164/02z, Volltext): Ob und wie bezeichnet wird, kann vereinbart werden, auch als Verzicht. Ob der Urheber eine solche Vereinbarung
  einseitig ändern kann, entscheidet eine Interessenabwägung; im Anlassfall durfte ein Komponist die Zustimmung zur Nennung widerrufen, weil er sich mit dem
  Werk nicht mehr identifizieren konnte (Wertung `aenderungNachAbwaegung`).
* **RS0126095**: keine förmliche Erklärung
  nötig, auch nach Veröffentlichung möglich, soweit nicht gegenüber Dritten wirksam verzichtet wurde.
* **RS0077644** (4 Ob 101/93): Wer unbefugt benützt, darf gar nichts ändern, außer das Gesetz lässt es zu; Satz 2 gilt für ihn nicht.
* **RS0126129** (4 Ob 49/10z): Der Umfang des Änderungsrechts folgt aus einer Interessenabwägung (Art und Intensität des Eingriffs, Gestaltungshöhe, Gebrauchszweck).
  **RS0132625** (4 Ob 250/18w): Kunst- und Meinungsfreiheit können dem Verbot von Änderungen entgegenstehen; Entstellung ist ein besonders schwerer Fall. Beides
  steckt in den Wertungen `nichtUntersagbar` und `schwerBeeintraechtigend`, die Grundrechtsabwägung wird nicht gerechnet.
* **RS0077618**: Die Rechte der §§ 19 bis 21 sind unter Umständen an Verwertungsgesellschaften übertragbar (nicht gerechnet).

## Spannungen

### § 19 Abs 2 und der Verzicht auf die Namensnennung
**Art:** Ergänzung.
**Wortlaut:** § 19 Abs 2 erklärt den Verzicht auf „dieses Recht“ (die Urheberschaft in Anspruch zu nehmen) für unwirksam; zum Verzicht auf die Nennung (§ 20)
sagt das Gesetz nichts.
**Rechtsprechung:** RS0116163: Das Recht auf Namensnennung ist verzichtbar.
**Modell:** `verzichtWirksam` trennt beides; Urheberschaft unwirksam, Nennung wirksam, Sonstiges offen.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1), der Schutz läuft (§§ 60 ff) und keine freie Werknutzung (§§ 41 ff) und keine
  Einwilligung greift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19–21 UrhG, OGH RS0116163, RS0077644 | `urhg_verzicht_auf_urheberschaft_unwirksam`, `urhg_unbefugter_darf_nichts_aendern`

namespace AustrianLawLean.UrhG.GeistigeInteressen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- Wer die Urheberschaft verteidigt. -/
inductive Wer where
  | schoepfer
  /-- Personen, auf die das Urheberrecht übergegangen ist, nach dem Tod des Schöpfers. -/
  | rechtsnachfolgerNachTod
  | andere
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Wird die Urheberschaft bestritten oder einem anderen zugeschrieben, darf der Schöpfer sie in Anspruch nehmen, nach seinem Tod die Rechtsnachfolger
    wahren.
    @key 10001848/p19/abs1/satz1
    @key 10001848/p19/abs1/satz2 -/
def urheberschaftGeltendMachen (bestrittenOderAnderemZugeschrieben : Wertung) : Wer → Anspruchsfolge
  | .schoepfer => folgtWenn bestrittenOderAnderemZugeschrieben
  | .rechtsnachfolgerNachTod => folgtWenn bestrittenOderAnderemZugeschrieben
  | .andere => .nichtAusDieser

theorem urhg_urheberschaft_beispiele :
    urheberschaftGeltendMachen ja .schoepfer = .besteht ∧ urheberschaftGeltendMachen ja .rechtsnachfolgerNachTod = .besteht ∧
    urheberschaftGeltendMachen ja .andere = .nichtAusDieser ∧ urheberschaftGeltendMachen nein .schoepfer = .nichtAusDieser ∧
    urheberschaftGeltendMachen offen .schoepfer = .offen := by decide

/-- Worauf verzichtet wird. -/
inductive Verzicht where
  | anerkennungDerUrheberschaft
  | namensnennung
  | aenderungsverbot
  deriving DecidableEq, Repr

/-- § 19 Abs 2 mit RS0116163: Ist der Verzicht wirksam? Für Änderungen regelt § 21 Abs 3 nur den pauschalen Fall (`aenderungZulaessig`).
    @key 10001848/p19/abs2 -/
def verzichtWirksam : Verzicht → Wertung
  | .anerkennungDerUrheberschaft => nein
  | .namensnennung => ja
  | .aenderungsverbot => offen

theorem urhg_verzicht_auf_urheberschaft_unwirksam : verzichtWirksam .anerkennungDerUrheberschaft = nein := rfl

theorem urhg_verzicht_beispiele : verzichtWirksam .namensnennung = ja ∧ verzichtWirksam .aenderungsverbot = offen := by decide

/-- § 20 Abs 1: Muss so bezeichnet werden, wie der Urheber bestimmt? `wirksamVerzichtet`: wirksamer Verzicht auf die Nennung (RS0116163). `vereinbartAnders`: eine
    Vereinbarung über die Bezeichnung, auch über einen Verzicht; sie bindet, außer die Interessenabwägung lässt die einseitige Änderung zu
    (`aenderungNachAbwaegung`, RS0116597).
    @key 10001848/p20/abs1 -/
def bezeichnungVerlangbar (urheberBestimmtNennung wirksamVerzichtet vereinbartAnders aenderungNachAbwaegung : Wertung) : Wertung :=
  und urheberBestimmtNennung (oder (nicht (oder wirksamVerzichtet vereinbartAnders)) (und vereinbartAnders aenderungNachAbwaegung))

theorem urhg_bezeichnung_beispiele :
    bezeichnungVerlangbar ja nein nein nein = ja ∧ bezeichnungVerlangbar nein nein nein ja = nein ∧ bezeichnungVerlangbar offen nein nein ja = offen ∧
    bezeichnungVerlangbar ja ja nein ja = nein ∧ bezeichnungVerlangbar ja nein ja nein = nein ∧ bezeichnungVerlangbar ja nein ja ja = ja ∧
    bezeichnungVerlangbar ja ja ja ja = ja ∧ bezeichnungVerlangbar ja ja ja nein = nein ∧ bezeichnungVerlangbar ja nein ja offen = offen ∧
    bezeichnungVerlangbar ja offen nein nein = offen ∧ bezeichnungVerlangbar ja nein offen nein = offen := by decide

/-- § 20 Abs 2: Ist die Bezeichnung einer Bearbeitung verboten? `ausgeschlossen`: sie darf so nicht angebracht werden.
    @key 10001848/p20/abs2 -/
def bearbeitungsBezeichnungVerboten (anscheinDesOriginals : Wertung) : Anspruchsfolge := ausgeschlossenWenn anscheinDesOriginals

/-- § 20 Abs 3: Vervielfältigungsstücken bildender Werke darf durch die Bezeichnung nicht der Anschein eines Urstücks verliehen werden.
    @key 10001848/p20/abs3 -/
def kopieBezeichnungVerboten (kopieEinesBildendenWerks anscheinDesUrstuecks : Wertung) : Anspruchsfolge := ausgeschlossenWenn (und kopieEinesBildendenWerks anscheinDesUrstuecks)

theorem urhg_anschein_beispiele :
    bearbeitungsBezeichnungVerboten ja = .ausgeschlossen ∧ bearbeitungsBezeichnungVerboten nein = .nichtAusDieser ∧
    kopieBezeichnungVerboten ja ja = .ausgeschlossen ∧ kopieBezeichnungVerboten nein ja = .nichtAusDieser ∧ kopieBezeichnungVerboten ja nein = .nichtAusDieser := by decide

/-- § 21 Abs 1 und 2: Gilt das Änderungsverbot? Wenn das Werk öffentlich zugänglich benutzt oder zur Verbreitung vervielfältigt wird, bei Urstücken der bildenden
    Künste immer.
    @key 10001848/p21/abs2 -/
def aenderungsverbotGilt (oeffentlichBenutzt zurVerbreitungVervielfaeltigt urstueckBildendeKunst : Wertung) : Wertung :=
  oder oeffentlichBenutzt (oder zurVerbreitungVervielfaeltigt urstueckBildendeKunst)

theorem urhg_verbot_gilt_beispiele :
    aenderungsverbotGilt ja nein nein = ja ∧ aenderungsverbotGilt nein ja nein = ja ∧ aenderungsverbotGilt nein nein ja = ja ∧ aenderungsverbotGilt nein nein nein = nein ∧
    aenderungsverbotGilt nein offen nein = offen := by decide

/-- § 21 Abs 1 und 3: Ist die Änderung zulässig, wenn das Verbot gilt? Das Gesetz lässt sie zu, oder der Urheber willigt in diese Änderung ein, oder der Berechtigte
    darf sie nach den Gebräuchen vornehmen, oder die pauschale Einwilligung deckt sie, weil sie die geistigen Interessen nicht schwer beeinträchtigt.
    @key 10001848/p21/abs1/satz1
    @key 10001848/p21/abs1/satz2
    @key 10001848/p21/abs3 -/
def aenderungZulaessig (nutzerBerechtigt gesetzLaesstZu eingewilligtInDieseAenderung pauschalEingewilligt nichtUntersagbarNachGebrauch schwerBeeintraechtigend : Wertung) : Wertung :=
  oder gesetzLaesstZu (oder eingewilligtInDieseAenderung
    (oder (und nutzerBerechtigt nichtUntersagbarNachGebrauch) (und pauschalEingewilligt (nicht schwerBeeintraechtigend))))

theorem urhg_unbefugter_darf_nichts_aendern : aenderungZulaessig nein nein nein nein ja ja = nein := rfl

theorem urhg_aenderung_beispiele :
    aenderungZulaessig nein ja nein nein nein nein = ja ∧ aenderungZulaessig nein nein ja nein nein nein = ja ∧ aenderungZulaessig ja nein nein nein ja nein = ja ∧
    aenderungZulaessig ja nein nein nein nein nein = nein ∧ aenderungZulaessig nein nein nein ja nein nein = ja ∧ aenderungZulaessig nein nein nein ja nein ja = nein ∧
    aenderungZulaessig nein nein ja ja nein ja = ja ∧ aenderungZulaessig nein nein nein ja nein offen = offen ∧ aenderungZulaessig nein nein nein nein ja nein = nein := by decide

end AustrianLawLean.UrhG.GeistigeInteressen
