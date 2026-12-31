import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Liegenschaftsbewertungsgesetz: Geltungsbereich, Verkehrswert, Übergang und Pflichtangaben des Gutachtens (§§ 1, 2, 9, 10, Art. 4)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Liegenschaftsbewertungsgesetz, BGBl. Nr. 150/1992, Gesetzesnummer 10003036, Fassung für den 30. Dezember 2026. Dokumentnummern:
§ 1 `NOR12035982`, § 2 `NOR12035983`, § 9 `NOR12035990`, § 10 `NOR12035991`, Art. 4 `NOR12035994` (alle ab 1. Juli 1992).

Zitate (wörtlich, RIS):
* § 1 Abs 1: „Dieses Bundesgesetz gilt für die Ermittlung des Wertes (Bewertung) von Liegenschaften, Liegenschaftsteilen und Überbauten im
  Sinn des § 435 ABGB sowie von damit verbundenen Rechten und darauf ruhenden Lasten in allen gerichtlichen Verfahren.“
* § 1 Abs 2: „… sofern vorgesehen ist, daß der Bescheid, zu dessen Erlassung der Wert ermittelt wird, mit der Anrufung eines Gerichts außer
  Kraft tritt, und sofern die Verwaltungsvorschriften nichts anderes bestimmen.“
* § 2 Abs 1: „Sofern durch Gesetz oder Rechtsgeschäft nichts anderes bestimmt wird, ist der Verkehrswert der Sache zu ermitteln.“
* § 2 Abs 2: „Verkehrswert ist der Preis, der bei einer Veräußerung der Sache üblicherweise im redlichen Geschäftsverkehr für sie erzielt
  werden kann.“
* § 9 Abs 1 Z 1 bis 3 und Abs 2, § 10 Abs 1 bis 5: siehe die Funktion `fehlend`.
* Art. 4 Abs 2 Z 1 lit a: „Dieses Bundesgesetz ist anzuwenden auf a) Bewertungen, die ab dem 1. Juli 1992 angeordnet werden, auch wenn der
  Bewertungsstichtag vor dem 1. Juli 1992 liegt,“; Abs 2 Z 2: „Im übrigen sind Bewertungen nach den bisher geltenden Vorschriften
  vorzunehmen.“

## Geltungsbeginn

* Das Gesetz tritt nach Art. 4 Abs 1 am 1. Juli 1992 in Kraft. Die Fassung im RIS ist die einzige; es gibt keine frühere Fassung im Text.
* Für die Übergangsfrage zählt der Tag, an dem die Bewertung angeordnet wird, nicht der Bewertungsstichtag (`massgeblich`). Das Modell
  nimmt deshalb keinen Stichtag als Eingabe.

## Was modelliert ist

* **Geltungsbereich (§ 1):** `geltungsbereich`. Die Eingaben sind Tatsachen (Liegenschaft, Gericht oder Verwaltungsverfahren, Bundesrecht,
  Außer-Kraft-Treten des Bescheids) und eine Wertung (`anderesBestimmt`: die Verwaltungsvorschriften bestimmen etwas anderes).
* **Verkehrswert als Maßstab (§ 2 Abs 1):** `verkehrswertMassstab`. Ob Gesetz oder Rechtsgeschäft etwas anderes bestimmen, ist eine Wertung.
* **Übergang (Art. 4):** `massgeblich`. Anordnung ab dem 1. Juli 1992: dieses Gesetz; davor: die bisher geltenden Vorschriften.
* **Pflichtangaben des Gutachtens (§ 9 Abs 1 und 2, § 10):** `fehlend`. Die Angaben sind Tatsachen (Pflichtfelder ohne Voreinstellung). Das
  Ergebnis ist die Liste der fehlenden Angaben; `[]` heißt: alle Angaben sind gemacht. Ob die Angaben richtig sind, prüft das Modell nicht.

## Lesarten

* **Verwaltungsverfahren nur nach Bundesrecht (§ 1 Abs 2).** Der Text spricht von „bundesgesetzlichen Verwaltungsvorschriften“. Für
  Landesrecht schweigt er. Das Modell gibt darum `offen`, nicht `nein`.
* **Keine Anwendung außerhalb der beiden Verfahrensarten (§ 1 Abs 1 und 2).** Liegt weder ein gerichtliches Verfahren noch ein
  Verwaltungsverfahren der genannten Art vor, gibt das Modell `nein` (‚dieses Gesetz gilt dafür nicht‘). Das ist eine Lesart der
  Aufzählung, kein ausdrücklicher Satz des Gesetzes.
* **Pflichtangaben nur bei Rechten, die den Wert beeinflussen (§ 9 Abs 2).** „Wenn mit der zu bewertenden Sache Rechte oder Lasten verbunden
  sind“ verlangt die Angabe; sind keine vorhanden, fehlt nichts. Die Angabe nach § 10 Abs 5 (Vor- und Nachteile, Dauer) verlangt das Modell
  nur, wenn die Rechte nach dem Vorteil des Berechtigten bewertet werden (§ 3 Abs 3).
* **Ein Verfahren muss angegeben sein (§ 9 Abs 1 Z 3).** Ohne angegebenes Verfahren fehlt die Angabe nach § 9 Abs 1 Z 3 (`lb_ohne_verfahren`),
  so dass das Gutachten nie vollständig ist.

## Rechtsprechung

Die Suche im RIS (Stand 29. Dezember 2026: `LiegenschaftsbewertungsG 1992`, Vwgh 27 Treffer, Lvwg 6 Treffer, Vfgh 0,
Justiz 0; `LBG` Vwgh 557) und die Abfrage nach Rechtssätzen zum Gesetz ergaben für die modellierten Stellen:

* VwGH, Ro 2023/16/0009, 22. Mai 2025, ECLI:AT:VWGH:2025:RO2023160009.J02: Auslegung: »Weder der Bestimmung des § 26 Abs. 1 GGG noch jener
  des § 2 Abs. 2 LBG ist entnehmbar, dass nur dingliche Rechte bzw. Lasten wertbeeinflussend sein können.« Ein Rechtssatz, der über
  den Wortlaut von § 2 Abs 2 hinausgeht (er betrifft obligatorische Rechte, die den Verkehrswert beeinflussen).
* VwGH, Ra 2021/13/0117, 24. Jänner 2022, ECLI:AT:VWGH:2022:RA2021130117.L06: Zu § 3 Abs 3: »Eine allgemeine (abstrakte) Bewertung des
  Belastungs- und Veräußerungsverbotes scheidet aus« (Verweis auf VwGH 22.10.2013, 2012/10/0141). Rechtssatz zur Bewertung von
  Rechten und Lasten nach dem Vorteil (§ 3 Abs 3), nicht modelliert.
* VwGH, Ra 2022/11/0186, 12. September 2024, ECLI:AT:VWGH:2024:RA2022110186.L03: »Beim ortsüblichen Verkehrswert … handelt es sich um einen Preis,
  nicht aber ein ‚Preisband‘ (vgl. § 2 Abs. 2 Liegenschaftsbewertungsgesetz).« Das bestätigt den Wortlaut von § 2 Abs 2 zum Preis; es ist ein
  Rechtssatz nur insoweit, als er den Preis gegen das Preisband abgrenzt, und betrifft das NÖ GVG 2007.
* Die übrigen Treffer zu § 2 Abs 2 (VwGH Ra 2020/16/0052, Ro 2019/16/0014, Ra 2019/16/0122, Ra 2022/16/0031) geben den Wortlaut von § 2 Abs 2
  als Stammrechtssatz zum Gerichtsgebührengesetz wieder; sie gehören als Quelle in den Kopf, nicht als eigener Rechtssatz.
* VwGH, Ra 2020/11/0196, 25. Februar 2022, ECLI:AT:VWGH:2022:RA2020110196.L05: Zum Salzburger Grundverkehrsgesetz 2001: »so ergibt sich dies im vorliegenden Fall bereits aus § 1 LiegenschaftsbewertungsG 1992.« Der Rechtssatz betrifft diesen Fall.
* VwGH, 2006/02/0060, 31. März 2006, ECLI:AT:VWGH:2006:2006020060.X04: Zum Vorarlberger Grundverkehrsgesetz, das auf dieses Gesetz nicht verweist: Der Unabhängige Verwaltungssenat habe es bei der Ermittlung des ortsüblichen Preises »jedenfalls nicht die Bestimmungen des LiegenschaftsbewertungsG 1992 anzuwenden«. Die Lesart `offen` für Landesrecht bleibt, weil ein Landesgesetz auf dieses Gesetz verweisen kann.
* LVwG Vorarlberg, LVwG-301-19/2018-R14, 5. Dezember 2019, LVWGR_VO_20191205_LVwG_301_19_2018_R14_01: »Das verwaltungsgerichtliche Verfahren ist vom Geltungsbereich des Liegenschaftsbewertungsgesetzes umfasst.« Das bestätigt den Geltungsbereich in gerichtlichen Verfahren (§ 1 Abs 1), auf die die Verwaltungsgerichte erkennen.
* Art. 4 und Übergangsfragen: keine Rechtsprechung im Treffersatz.
* § 9 und § 10 (Pflichtangaben des Gutachtens): Abfragen nach Rechtssätzen für Vwgh und Justiz und nach Entscheidungstexten für Vwgh (Stand
  29. Dezember 2026) ergaben keinen Treffer. Die Pflichtangaben stehen deshalb ohne Rechtssatz da.

## Befunde

* **Der Verkehrswert ist der Maßstab.** Die Funktion `verkehrswertMassstab` gibt nur an, ob der Verkehrswert der Maßstab ist; sie
  gibt keinen Betrag aus.
* **Die Anordnung entscheidet, nicht der Stichtag.** Eine Bewertung, die am 30. Juni 1992 angeordnet wurde, folgt den bisherigen Vorschriften,
  auch wenn der Stichtag nach dem 1. Juli 1992 liegt; eine am 1. Juli 1992 angeordnete folgt diesem Gesetz (`lb_anordnung_zaehlt`).
* **Ein Gutachten ohne Verfahren ist unvollständig**, und ein Verfahren ohne Begründung des Zinssatzes fehlt in der Angabe nach § 10 Abs 2
  (`lb_ertrag_zinssatz`).

## Nicht modelliert

* § 2 Abs 3 (ideelle Wertzumessung bleibt außer Betracht) und die Abgrenzung des Verkehrswerts im Einzelnen: Wertung der Tatsachen, nicht
  Rechnung.
* § 3 und § 4 bis § 7 (Verfahren selbst: Vergleichswert, Ertragswert, Sachwert, Zu- und Abschläge, Auswahl): Die Zahlen kommen aus dem Gutachten,
  nicht aus dem Gesetz. Keine Rechnung im Modell.
* § 8 (gerichtlich beeideter Sachverständiger, Festsetzung des Stichtags, schriftliche oder mündliche Erstattung): Verfahrensrecht; die Angabe
  des Stichtags in § 9 Abs 1 Z 1 ist als Eingabe geführt.
* Art. 4 Abs 2 Z 1 lit b und c (Verlassenschafts- und Exekutionsverfahren nach den Artikeln II und III des Bundesgesetzes): anderes Gesetz.
* Art. 4 Abs 3 (Außerkrafttreten der Realschätzungsordnung und zweier Verordnungen): nicht geprüft.
* § 1 Abs 2 Bundesrecht: welche Verwaltungsvorschriften das sind, ist Tatfrage (Eingabe).
* § 2 Abs 2 (Verkehrswert als Preis, der bei einer Veräußerung im redlichen Geschäftsverkehr erzielt werden kann): nur der Maßstab im Befund, nicht als Rechnung.
* § 8 Abs 4 und 5 (anderer Wert als der Verkehrswert; Verzicht auf den Sachverständigen) und Art. 4 Abs 4 (Vollziehung).

Stellen ohne Modell:

@nicht-modelliert 10003036/p2/abs2: Begriff des Verkehrswerts: Maßstab für die Bewertung der Tatsachen, keine Rechnung.
@nicht-modelliert 10003036/p2/abs3: Ausschluss der besonderen Vorliebe: Wertung der Tatsachen im Gutachten.
@nicht-modelliert 10003036/art4/abs2/satz1, 10003036/art4/abs2/litb, 10003036/art4/abs2/litc: Anwendung auf anhängige Verlassenschafts- und Exekutionsverfahren und sonst früheres Recht: anderes Gesetz oder Vorrecht, nicht geprüft.
@nicht-modelliert 10003036/art4/abs3: Außerkrafttreten früherer Vorschriften.
@nicht-modelliert 10003036/art4/abs4: Vollziehungsklausel.

-/

-- Modultabelle: §§ 1, 2, 9, 10 und Art. 4 LBewG | `lb_geltung_verwaltung`, `lb_anordnung_zaehlt`, `lb_ertrag_zinssatz`, `lb_vollstaendig_braucht_verfahren`

namespace AustrianLawLean.LBewG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Der Sachverhalt für § 1: Liegenschaft oder Recht, Verfahrensart, Bundesrecht, Außer-Kraft-Treten und die Wertung, ob die
    Verwaltungsvorschriften etwas anderes bestimmen. Alle Felder sind Pflichtangaben. -/
structure Bewertungsfall where
  /-- Liegenschaft, Liegenschaftsteil, Überbau oder damit verbundenes Recht oder Last (§ 1 Abs 1). -/
  liegenschaftOderRecht : Bool
  /-- Das Verwaltungsverfahren beruht auf einer bundesgesetzlichen Verwaltungsvorschrift (§ 1 Abs 2). -/
  bundesrecht : Bool
  /-- Gerichtliches Verfahren (§ 1 Abs 1), auch ein Verfahren vor einem Verwaltungsgericht. -/
  gerichtsverfahren : Bool
  /-- Verwaltungsverfahren, dessen Bescheid mit der Anrufung eines Gerichts außer Kraft tritt (§ 1 Abs 2, erster Teil). -/
  verwaltungsverfahren : Bool
  /-- Der Bescheid tritt mit der Anrufung eines Gerichts außer Kraft (§ 1 Abs 2, erster Teil). -/
  bescheidAusserKraft : Bool
  /-- Die Verwaltungsvorschriften bestimmen etwas anderes (§ 1 Abs 2, zweiter Teil): `ja` heißt: sie bestimmen es. -/
  anderesBestimmt : Wertung

/-- Gilt dieses Gesetz für die Ermittlung des Werts? § 1 Abs 1: in allen gerichtlichen Verfahren, bei Liegenschaften im Sinn des § 435
    ABGB. § 1 Abs 2: in Verwaltungsverfahren nach Bundesrecht, deren Bescheid mit der Anrufung eines Gerichts außer Kraft tritt, sofern die
    Verwaltungsvorschriften nichts anderes bestimmen. Bei Landesrecht `offen`.

    @key 10003036/p1/abs1, 10003036/p1/abs2 -/
def geltungsbereich (f : Bewertungsfall) : Wertung :=
  if !f.liegenschaftOderRecht then .nein
  else if f.gerichtsverfahren then .ja
  else if f.verwaltungsverfahren && f.bundesrecht then
    Wertung.und (Wertung.ofBool f.bescheidAusserKraft) (Wertung.nicht f.anderesBestimmt)
  else if f.verwaltungsverfahren then .offen
  else .nein

/-- Maßstab nach § 2 Abs 1: der Verkehrswert (`ja`), wenn Gesetz oder Rechtsgeschäft nichts anderes bestimmen; sonst `nein`.

    @key 10003036/p2/abs1 -/
def verkehrswertMassstab (anderesBestimmt : Wertung) : Wertung :=
  Wertung.nicht anderesBestimmt

/-- Welches Recht für eine Bewertung gilt (Art. 4 Abs 2): dieses Gesetz, wenn die Bewertung ab dem 1. Juli 1992 angeordnet wird; sonst die
    bisher geltenden Vorschriften. Der Bewertungsstichtag spielt keine Rolle. -/
inductive Massgeblich where
  | dieses
  | bisher
  deriving DecidableEq, Repr

/-- Die Anordnung zählt (Art. 4 Abs 2 Z 1 lit a).

    @key 10003036/art4/abs1, 10003036/art4/abs2/lita -/
def massgeblich (angeordnet : Datum) : Massgeblich :=
  if Datum.le ⟨1992, 7, 1⟩ angeordnet then .dieses else .bisher

/-- Die Wertverfahren nach §§ 4 bis 6 und das andere Verfahren nach § 10 Abs 4. -/
inductive Methode where
  | vergleich
  | ertrag
  | sach
  | andere
  deriving DecidableEq, Repr

/-- Die Angaben, die § 10 je Verfahren verlangt. Alle Felder sind Pflichtangaben. -/
structure MethodenAngaben where
  /-- § 10 Abs 1: Vergleichsobjekte mit ihren Wertbestimmungsmerkmalen angeführt, Kaufpreise angegeben, Zu- und Abschläge, Auf- und Abwertungen und Berichtigungen begründet. -/
  vergleich : Bool
  /-- § 10 Abs 2: die Wahl des Kapitalisierungszinssatzes (Kapitalisierungsfaktors) begründet. -/
  ertrag : Bool
  /-- § 10 Abs 3: Raum- oder Flächenmeterpreise und Indices angegeben; Bauschäden, Baumängel, Reparaturbedarf und Abschläge gesondert beziffert. -/
  sach : Bool
  /-- § 10 Abs 4: die zugrunde gelegten Umstände und die Berücksichtigung des redlichen Geschäftsverkehrs dargestellt. -/
  andere : Bool
  /-- § 10 Abs 5: Vorteil des Berechtigten und Nachteil des Belasteten beschrieben, ihre Dauer angegeben, die Bewertung begründet. -/
  rechteLasten : Bool

/-- Die Angabe nach § 10 für ein Verfahren. -/
def angegeben : Methode → MethodenAngaben → Bool
  | .vergleich, a => a.vergleich
  | .ertrag, a => a.ertrag
  | .sach, a => a.sach
  | .andere, a => a.andere

/-- Das Gutachten: Pflichtangaben nach § 9 und § 10. Alle Felder sind Pflichtangaben. -/
structure Gutachten where
  /-- § 9 Abs 1 Z 1: Zweck des Gutachtens. -/
  zweck : Bool
  /-- § 9 Abs 1 Z 1: Bewertungsstichtag. -/
  stichtag : Bool
  /-- § 9 Abs 1 Z 1: Tag der Besichtigung und die dabei anwesenden Personen. -/
  besichtigungUndAnwesende : Bool
  /-- § 9 Abs 1 Z 1: verwendete Unterlagen. -/
  unterlagen : Bool
  /-- § 9 Abs 1 Z 2: Befund mit der Beschreibung der Sache. -/
  befund : Bool
  /-- § 9 Abs 1 Z 3: angewendetes Verfahren und Gründe für seine Auswahl. -/
  verfahrenBegruendet : Bool
  /-- § 9 Abs 2: Mit der Sache sind Rechte oder Lasten verbunden. -/
  rechteVorhanden : Bool
  /-- § 9 Abs 2: Inwieweit sie den Wert beeinflussen, ist angegeben und begründet. -/
  rechteBegruendet : Bool
  /-- Die Rechte oder Lasten werden nach dem Vorteil des Berechtigten bewertet (§ 3 Abs 3). -/
  rechteNachVorteil : Bool
  /-- Die angewendeten Verfahren (§ 3 Abs 1 und 2). -/
  verfahren : List Methode
  /-- Die Angaben nach § 10 für diese Verfahren. -/
  methoden : MethodenAngaben

/-- Eine fehlende Pflichtangabe. -/
inductive Mangel where
  | zweck
  | stichtag
  | besichtigung
  | unterlagen
  | befund
  | verfahrenBegruendet
  | rechte
  | methode
  deriving DecidableEq, Repr

/-- Rechte und Lasten: angegeben und begründet, wenn welche bestehen (§ 9 Abs 2); bei Bewertung nach dem Vorteil die Angaben nach § 10 Abs 5.

    @key 10003036/p9/abs2 -/
def rechteOk (g : Gutachten) : Bool :=
  (!g.rechteVorhanden || g.rechteBegruendet) && (!g.rechteNachVorteil || g.methoden.rechteLasten)

/-- Verfahren: mindestens eines angegeben, und für jedes die Angaben nach § 10. -/
def methodeOk (g : Gutachten) : Bool :=
  !g.verfahren.isEmpty && g.verfahren.all (fun m => angegeben m g.methoden)

/-- Die fehlenden Pflichtangaben nach § 9 und § 10. `[]`: vollständig (Prüfung der Form, nicht des Inhalts).

    @key 10003036/p9/abs1, 10003036/p10/abs1, 10003036/p10/abs2, 10003036/p10/abs3, 10003036/p10/abs4, 10003036/p10/abs5 -/
def fehlend (g : Gutachten) : List Mangel :=
  (if g.zweck then [] else [.zweck]) ++
  (if g.stichtag then [] else [.stichtag]) ++
  (if g.besichtigungUndAnwesende then [] else [.besichtigung]) ++
  (if g.unterlagen then [] else [.unterlagen]) ++
  (if g.befund then [] else [.befund]) ++
  (if g.verfahrenBegruendet then [] else [.verfahrenBegruendet]) ++
  (if rechteOk g then [] else [.rechte]) ++
  (if methodeOk g then [] else [.methode])

/-! ## Muster und Sätze -/

/-- Muster (Beispiel): Geltungsbereich eines Verwaltungsverfahrens nach Bundesrecht, Bescheid tritt mit Anrufung des Gerichts außer Kraft,
    keine andere Bestimmung. -/
def musterVerwaltung : Bewertungsfall :=
  { liegenschaftOderRecht := true, bundesrecht := true, gerichtsverfahren := false, verwaltungsverfahren := true,
    bescheidAusserKraft := true, anderesBestimmt := .nein }

/-- Muster (Beispiel): alle Angaben des § 10 gemacht. -/
def musterAngaben : MethodenAngaben :=
  { vergleich := true, ertrag := true, sach := true, andere := true, rechteLasten := true }

/-- Muster (Beispiel): ein vollständiges Vergleichswert-Gutachten ohne Rechte oder Lasten. -/
def musterGutachten : Gutachten :=
  { zweck := true, stichtag := true, besichtigungUndAnwesende := true, unterlagen := true, befund := true,
    verfahrenBegruendet := true, rechteVorhanden := false, rechteBegruendet := false, rechteNachVorteil := false,
    verfahren := [.vergleich], methoden := musterAngaben }

/-- Ein Verwaltungsverfahren ohne Außer-Kraft-Treten des Bescheids fällt nicht unter § 1 Abs 2: `nein`. -/
theorem lb_geltung_nein_ohne_ausser_kraft :
    geltungsbereich { musterVerwaltung with bescheidAusserKraft := false, verwaltungsverfahren := true } = .nein := by
  decide

/-- Im Verwaltungsverfahren nach Bundesrecht gilt das Gesetz, wenn der Bescheid außer Kraft tritt und nichts anderes bestimmt ist. -/
theorem lb_geltung_verwaltung :
    geltungsbereich musterVerwaltung = .ja ∧
    geltungsbereich { musterVerwaltung with anderesBestimmt := .ja } = .nein ∧
    geltungsbereich { musterVerwaltung with anderesBestimmt := .offen } = .offen ∧
    geltungsbereich { musterVerwaltung with bescheidAusserKraft := false } = .nein := by
  decide

/-- Bei Landesrecht schweigt § 1 Abs 2: `offen`. Im gerichtlichen Verfahren gilt das Gesetz unabhängig vom Bescheid. Ohne Liegenschaft `nein`. -/
theorem lb_geltung_landesrecht_gericht :
    geltungsbereich { musterVerwaltung with bundesrecht := false } = .offen ∧
    geltungsbereich { musterVerwaltung with gerichtsverfahren := true, verwaltungsverfahren := false } = .ja ∧
    geltungsbereich { musterVerwaltung with liegenschaftOderRecht := false } = .nein := by
  decide

/-- Verkehrswert ist der Maßstab, solange nichts anderes bestimmt ist.  -/
theorem lb_verkehrswert_beispiel :
    verkehrswertMassstab .nein = .ja ∧ verkehrswertMassstab .ja = .nein ∧ verkehrswertMassstab .offen = .offen := by
  decide

/-- Art. 4: Anordnung am 30. Juni 1992 nach den bisherigen Vorschriften, am 1. Juli 1992 nach diesem Gesetz. -/
theorem lb_anordnung_zaehlt :
    massgeblich ⟨1992, 6, 30⟩ = .bisher ∧ massgeblich ⟨1992, 7, 1⟩ = .dieses := by
  decide

/-- Das Muster ist vollständig; ohne Zweck fehlt genau diese Angabe. -/
theorem lb_vollstaendig_beispiel :
    fehlend musterGutachten = [] ∧ fehlend { musterGutachten with zweck := false } = [.zweck] := by
  decide

/-- Zinssatz nicht begründet (§ 10 Abs 2) beim Ertragswert: fehlt genau die Methodenangabe. Ohne Ertragswert ist es vollständig. -/
theorem lb_ertrag_zinssatz :
    fehlend { musterGutachten with verfahren := [.ertrag], methoden := { musterAngaben with ertrag := false } } = [.methode] ∧
    fehlend { musterGutachten with verfahren := [.vergleich], methoden := { musterAngaben with ertrag := false } } = [] := by
  decide

/-- Kein Verfahren angegeben: das Gutachten ist nie vollständig. -/
theorem lb_ohne_verfahren :
    fehlend { musterGutachten with verfahren := [] } = [.methode] := by
  decide

/-- Bestehen Rechte oder Lasten und sind sie nicht begründet, fehlt die Angabe nach § 9 Abs 2; bestehen keine, fehlt nichts. -/
theorem lb_rechte_begruendung :
    fehlend { musterGutachten with rechteVorhanden := true, rechteBegruendet := false } = [.rechte] ∧
    fehlend { musterGutachten with rechteVorhanden := false, rechteBegruendet := false } = [] := by
  decide

/-- Satz: Ein vollständiges Gutachten nennt mindestens ein Verfahren. -/
theorem lb_vollstaendig_braucht_verfahren (g : Gutachten) (h : fehlend g = []) : g.verfahren ≠ [] := by
  intro hv
  have hm : methodeOk g = false := by
    unfold methodeOk
    simp [hv]
  unfold fehlend at h
  simp [hm] at h

end AustrianLawLean.LBewG
