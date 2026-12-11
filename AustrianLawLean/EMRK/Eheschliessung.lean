import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.EPG.Begruendung

/-!
# Art 12 EMRK: Recht auf Eheschließung (Anschluss an EheG und EPG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Europäische Menschenrechtskonvention (Gesetzesnummer 10000308), Art 12 `NOR12016943`. Dazu § 1 EheG (`NOR40270601`, seit
1. August 2025: „Ehefähig ist, wer volljährig und entscheidungsfähig ist.“) und § 22 EheG (`NOR40270604`), § 44 ABGB (`NOR40199479`). Rechtsprechung am 11. Dezember 2026 im RIS gelesen:
`ris.py judikatur "EMRK Art12" --gericht Vfgh --text` (9 Treffer, alle gelesen), der Volltext von VfGH G81/2026 (`JFT_20261007_26G00081_00`) ganz.

Zitat: **Art 12 EMRK:** „Mit Erreichung des heiratsfähigen Alters haben Männer und Frauen gemäß den einschlägigen nationalen Gesetzen das Recht, eine Ehe einzugehen und eine Familie zu gründen.“

## Rechtsprechung (Rechtssatz im Wortlaut)

* **VfGH G81/2026** (7. 10. 2026, ECLI:AT:VFGH:2026:G81.2026, Rechtssatz JFR_20261007_26G00081_01; Abweisung des Parteiantrags auf Aufhebung der Wortfolge „volljährig und“ in § 1 EheG idF BGBl. I Nr. 46/2025):
  „Die Anwendbarkeit von Art12 EMRK ist auf Personen im „heiratsfähigen Alter“ beschränkt. Die Bestimmung legt weder fest, wann dieses Alter erreicht ist, noch sieht sie eine Ober- oder Untergrenze
  für das heiratsfähige Alter vor. Art12 EMRK verweist für die Beurteilung des heiratsfähigen Alters vielmehr auf die nationale Gesetzgebung der Konventionsstaaten. Für die Ausgestaltung des Rechts auf
  Eheschließung durch den Gesetzgeber enthält Art12 EMRK keine inhaltlichen Schranken. Allerdings darf die Eheschließungsfreiheit nicht in einer Art und Weise beschränkt werden, die den Wesensgehalt der Garantie
  beeinträchtigt. Im Rahmen seines Gestaltungsspielraumes kann der Gesetzgeber Beschränkungen des Rechts auf Eheschließung vornehmen, wenn diese sich auf öffentliche Interessen gründen und nicht willkürlich oder
  unverhältnismäßig sind. Indem der Gesetzgeber in §1 EheG die Ehefähigkeit ohne Ausnahme an das Erreichen der Volljährigkeit knüpft, legt er das heiratsfähige Alter iSd Art12 EMRK durch ein einschlägiges
  nationales Gesetz fest.“ Weiter: „Mit dem Schutz Minderjähriger vor zu früher Heirat und der Verhinderung von Kinder- und Zwangsheiraten verfolgt der Gesetzgeber ein öffentliches Interesse. Seinen durch
  Art12 EMRK eingeräumten Gestaltungsspielraum überschreitet der Gesetzgeber mit der in §1 EheG getroffenen Regelung nicht.“ Und: „Außerdem verunmöglicht die in Rede stehende Regelung eine Eheschließung
  keineswegs generell, sondern schiebt bloß den Zeitpunkt auf, zu dem die Ehe wirksam geschlossen werden kann.“ Zu Art 8: „In Anbetracht des zu Art12 EMRK Gesagten liegt auch kein Verstoß gegen das Recht auf
  Achtung des Privat- und Familienlebens gemäß Art8 EMRK vor.“
* **VfGH G91/98; G116/98** (14. 10. 1999, ECLI:AT:VFGH:1999:G91.1998, Rechtssatz JFR_10008986_98G00091_01; Verbot der künstlichen Fortpflanzung mittels In-vitro-Fertilisation bei Samenspende Dritter und der Eizellspende): Ein Eingriff in das Familienleben (Art 8 Abs 1), der nach Art 8 Abs 2 gerechtfertigt ist, kann nicht zugleich eine Verletzung des Art 12 sein
  (der Rechtssatz beruft sich auf die EKMR im Fall Graf-Zwahlen und auf VfSlg 8691/1979, dort zum Recht auf Familiengründung); daher gilt: „der Bezug zu Art12 EMRK nicht gesondert untersucht zu werden braucht“. Der Rechtssatz betrifft Eingriffe in das Recht auf Familiengründung; über das Mindestalter sagt er nichts.
* **VfGH B311/77** (6. 12. 1979, ECLI:AT:VFGH:1979:B311.1979, Rechtssatz JFR_19791206_77B00311_01): Das Recht, eine Ehe einzugehen und eine Familie zu gründen, „ist nur nach Maßgabe der einschlägigen nationalen
  Gesetze gewährleistet“ (Strafvollzugsgesetz als solches Gesetz).

## Modell

* **`heiratsfaehigesAlter`:** Nach G81/2026 knüpft § 1 EheG das „heiratsfähige Alter“ im Sinn des Art 12 an die **Volljährigkeit** (§ 21 Abs 2 ABGB: 18 Jahre). Die Entscheidungsfähigkeit, die § 1 EheG ebenfalls
  verlangt, gehört nach dem Rechtssatz **nicht** zum „heiratsfähigen Alter“; ob die Verneinung der Entscheidungsfähigkeit Art 12 genügt, hat der VfGH dort nicht entschieden (das Modell lässt es `offen`).
* **`Beschraenkung` und `pruefeRegelung`:** Der Maßstab des Rechtssatzes als Wertungen mit der Voreinstellung `offen` (Wesensgehalt beeinträchtigt, öffentliches Interesse, willkürlich oder unverhältnismäßig). `gewahrt`
  nur, wenn alle drei im Sinn des Rechtssatzes entschieden sind. **Auslegung:** Der Rechtssatz sagt wörtlich, der Gesetzgeber „kann“ beschränken, „wenn“ die Beschränkung sich auf öffentliche Interessen gründet und nicht willkürlich oder
  unverhältnismäßig ist, und die Eheschließungsfreiheit „darf nicht“ in einer den Wesensgehalt beeinträchtigenden Weise beschränkt werden. Nur die Wesensgehalt-Schranke ist damit ausdrücklich eine Verbotsaussage; dass eine Beschränkung ohne öffentliches
  Interesse oder mit Willkür **verletzt**, ist der **Umkehrschluss** des „wenn“ (Lesart, kein Wortlaut des Rechtssatzes).
* **`pruefe`:** Eine Person unter 18 Jahren hat kein heiratsfähiges Alter; Art 12 ist auf sie nicht anwendbar (`nichtAnwendbar`: das ist weder „erlaubt“ noch „verletzt“, nur: dieses Recht ist nicht einschlägig). Ob die **Altersgrenze selbst** zulässig ist,
  prüft `pruefeRegelung` (G81/2026: ja, mit den Wertungen des VfGH, `g81_2026_gewahrt`). **Schluss des Modells, kein Wortlaut des VfGH:** Der Rechtssatz sagt, die Anwendbarkeit des Art 12 sei „auf Personen im „heiratsfähigen Alter“ beschränkt“ und der Gesetzgeber lege das heiratsfähige Alter mit der Volljährigkeit fest;
  dass Art 12 deshalb auf eine Minderjährige „nicht anwendbar“ ist, spricht der VfGH für die Antragstellerin nicht aus, und er misst die Altersgrenze selbst zugleich am Maßstab des Art 12 (Gestaltungsspielraum, Wesensgehalt). Beide Zeilen (`nichtAnwendbar` für die Person, `gewahrt` für die Regelung) sind deshalb nebeneinander zu lesen.
* **EPG:** `partnerschaft_gleiche_altersgrenze`: Die Fähigkeit, eine eingetragene Partnerschaft zu begründen (§ 4 EPG), hat dieselbe Altersgrenze; das Modell gibt dem Gesetzgeber in Art 12 den Spielraum, den der Wortlaut „gemäß den einschlägigen nationalen Gesetzen“ lässt.
  Die eingetragene Partnerschaft selbst steht nicht in Art 12 (dort steht nur die Ehe); sie ist hier nur der Vergleich.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Alle drei Wertungen der `Beschraenkung` haben die Voreinstellung `offen`; das Ergebnis hat dafür einen eigenen Ausgang (`Ergebnis.offen`), der nie „gewahrt“ ist (`offen_nie_gewahrt`). Ein feststehender Mangel (Wesensgehalt `ja`, kein öffentliches Interesse oder Willkür feststehend)
schlägt ein offenes anderes Merkmal (`wesensgehalt_schlaegt_offen`, Kleene-„und“). `nichtAnwendbar` heißt nur „Art 12 nicht einschlägig“, nie „zulässig“.

## Befunde

* **Das heiratsfähige Alter bestimmt das nationale Gesetz (`heiratsfaehigesAlter_iff`, `ehefaehig_heiratsfaehig`):** Wer nach § 1 EheG ehefähig ist, hat das heiratsfähige Alter; die Umkehrung gilt nicht (`volljaehrig_nicht_ehefaehig`: eine volljährige Person ohne Entscheidungsfähigkeit ist
  nicht ehefähig, hat aber das heiratsfähige Alter).
* **Die Altersgrenze von 18 hält den Maßstab des VfGH (`g81_2026_gewahrt`, `siebzehn_nichtAnwendbar`):** Mit den Wertungen von G81/2026 (kein Wesensgehalt, öffentliches Interesse, nicht willkürlich oder unverhältnismäßig) ist die Regelung `gewahrt`; die 17-jährige Person
  fällt nach dem Modell gar nicht unter Art 12 (`nichtAnwendbar`; Schluss aus dem Rechtssatz, siehe `pruefe`), die 18-jährige schon (`achtzehn_anwendbar`).
* **Der Wesensgehalt ist eine harte Schranke (`wesensgehalt_schlaegt_offen`, `gewahrt_iff`):** Ist der Wesensgehalt beeinträchtigt, ist die Regelung `verletzt`, gleich wie die anderen Wertungen ausfallen; `gewahrt` setzt alle drei entschieden voraus.

## Spannungen

### Art 12 EMRK spricht von „Männern und Frauen“, § 44 ABGB heute von „zwey Personen“
**Art:** Novelle

**Wortlaut:** Art 12 EMRK: „… haben Männer und Frauen … das Recht, eine Ehe einzugehen und eine Familie zu gründen.“ (`NOR12016943`); § 44 ABGB: „In dem Ehevertrage erklären zwey Personen gesetzmäßig ihren Willen, in unzertrennlicher Gemeinschaft zu leben, Kinder zu zeugen, sie zu erziehen,
und sich gegenseitigen Beystand zu leisten.“ (`NOR40199479`)

**Rechtsprechung:** VfGH B777/03, 12. 12. 2003 (zu § 44 ABGB in der Fassung mit „verschiedenen Geschlechtes“): „Weder der Gleichheitssatz der österreichischen Bundesverfassung noch die Europäische Menschenrechtskonvention (arg „Männer und Frauen“ in Art12 EMRK) gebieten eine Ausdehnung der auf die grundsätzliche
Möglichkeit der Elternschaft ausgerichteten Ehe auf Beziehungen anderer Art.“ VfGH G258/2017 ua, 4. 12. 2017 (Aufhebung der Wortfolge „verschiedenen Geschlechtes“ in § 44 ABGB): „Die gesetzliche Trennung verschiedengeschlechtlicher und gleichgeschlechtlicher Beziehungen in zwei unterschiedliche Rechtsinstitute verstößt damit gegen das Verbot
des Gleichheitsgrundsatzes, Menschen auf Grund personaler Merkmale wie hier der sexuellen Orientierung zu diskriminieren.“ Der Maßstab dort ist Art 7 Abs 1 B-VG, nicht Art 12 EMRK.

**Modell:** Das Modell folgt § 44 ABGB und § 1 EheG; die Ehefähigkeit hat kein Geschlechtsmerkmal (`EheG.Ehefaehigkeit.ehefaehig`). Ob Art 12 EMRK selbst die Ehe auf Verschiedengeschlechtliche beschränkt oder die Ausdehnung auf Gleichgeschlechtliche verbietet, entscheidet keiner der gelesenen Rechtssätze: B777/03 sagt, Art 12 gebiete die Ausdehnung nicht; B121/11 ua (9. 10. 2012, zur früheren Fassung des § 44 ABGB) sagt beiläufig, dass „die Ehe verfassungsrechtlich durch Art12 EMRK eine spezielle Regelung erfahren hat und ausdrücklich der Partnerschaft von Frau und Mann vorbehalten ist“
(im Zusammenhang mit der Gleichheitsprüfung der eingetragenen Partnerschaft); beide betreffen die frühere Fassung des § 44 ABGB. Das Modell sagt dazu nichts, und das Ergebnis `nichtAnwendbar` oder `gewahrt` gilt nur für die Frage der Altersgrenze.

## Nicht modelliert

* Die Eheverbote und Nichtigkeitsgründe der §§ 6 ff EheG (Verwandtschaft, Doppelehe, Namensehe), das internationale Privatrecht (Personalstatut der Verlobten), die Verfahren vor der Personenstandsbehörde (`PStG.Eheschliessung`) und alle Rechtsfolgen einer Verweigerung.
* Das Recht, „eine Familie zu gründen“ (Art 12 zweiter Teil), der Beurteilungsspielraum des EGMR, die Rechtsprechung des EGMR (nicht gelesen) und Beschränkungen für Strafgefangene (VfGH B311/77, gelesen, nicht modelliert).
* Ob eine Entscheidungsunfähigkeit eine Beschränkung des Rechts nach dem Maßstab des Rechtssatzes rechtfertigt (nicht entschieden, bleibt `offen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Eheschliessung

open Grundlagen.Wertung
open ABGB.Geschaeftsfaehigkeit (minderjaehrig)

/-- **Art 12 EMRK iVm § 1 EheG (nach VfGH G81/2026):** Das heiratsfähige Alter im Sinn des Art 12 ist in Österreich die Volljährigkeit (§ 21 Abs 2 ABGB: 18 Jahre). Nicht dazu gehört die Entscheidungsfähigkeit des § 1 EheG. -/
def heiratsfaehigesAlter (alter : Nat) : Bool := !minderjaehrig alter

/-- Das heiratsfähige Alter ist erreicht genau mit 18 Jahren. -/
theorem heiratsfaehigesAlter_iff (alter : Nat) : heiratsfaehigesAlter alter = true ↔ 18 ≤ alter := by
  simp [heiratsfaehigesAlter, minderjaehrig]

/-- Wer nach § 1 EheG ehefähig ist, hat das heiratsfähige Alter (die Altersgrenze des EheG ist die des Art 12 nach G81/2026). -/
theorem ehefaehig_heiratsfaehig (alter : Nat) (e : Bool) (h : EheG.Ehefaehigkeit.ehefaehig alter e = true) :
    heiratsfaehigesAlter alter = true := by
  rw [heiratsfaehigesAlter_iff]
  exact ((EheG.Ehefaehigkeit.ehefaehig_iff alter e).1 h).1

/-- Die Umkehrung gilt nicht: Eine volljährige Person ohne Entscheidungsfähigkeit hat das heiratsfähige Alter, ist aber nach § 1 EheG nicht ehefähig. -/
theorem volljaehrig_nicht_ehefaehig :
    heiratsfaehigesAlter 30 = true ∧ EheG.Ehefaehigkeit.ehefaehig 30 false = false := by decide

/-- Dieselbe Altersgrenze gilt für die eingetragene Partnerschaft (§ 4 EPG und § 1 EheG lauten gleich): `partnerschaftsfaehig` und `ehefaehig` sind für jedes Alter und jede Entscheidungsfähigkeit gleich. **Setzung (`rfl`):** beide Funktionen sind gleich definiert; der Satz beweist keine Rechtsfrage, er zeigt nur, dass das Modell beide Wortlaute gleich liest. -/
theorem partnerschaft_gleiche_altersgrenze (alter : Nat) (e : Bool) :
    EPG.Begruendung.partnerschaftsfaehig alter e = EheG.Ehefaehigkeit.ehefaehig alter e := rfl

/-- Der Maßstab des Rechtssatzes G81/2026 für die Beschränkung des Rechts auf Eheschließung durch den Gesetzgeber. Jede Wertung hat die Voreinstellung `offen`. -/
structure Beschraenkung where
  /-- „Allerdings darf die Eheschließungsfreiheit nicht in einer Art und Weise beschränkt werden, die den Wesensgehalt der Garantie beeinträchtigt.“ `ja`: beeinträchtigt. -/
  wesensgehaltBeeintraechtigt : Wertung := .offen
  /-- „… wenn diese sich auf öffentliche Interessen gründen …“ `ja`: Es gibt ein öffentliches Interesse. -/
  oeffentlichesInteresse : Wertung := .offen
  /-- „… und nicht willkürlich oder unverhältnismäßig sind.“ `ja`: willkürlich oder unverhältnismäßig. -/
  willkuerlichOderUnverhaeltnismaessig : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis. `nichtAnwendbar` heißt: Art 12 ist auf die Person nicht anwendbar (kein heiratsfähiges Alter), weder „erlaubt“ noch „verletzt“. `offen` ist nie „gewahrt“. -/
inductive Ergebnis where
  /-- Art 12 EMRK ist nicht einschlägig (kein heiratsfähiges Alter). -/
  | nichtAnwendbar
  /-- Die Beschränkung hält den Maßstab des Rechtssatzes. -/
  | gewahrt
  /-- Die Beschränkung hält ihn nicht. -/
  | verletzt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung, ob die Beschränkung gedeckt ist: kein Eingriff in den Wesensgehalt, ein öffentliches Interesse, nicht willkürlich oder unverhältnismäßig (Kleene-„und“, G81/2026). -/
def Beschraenkung.gedeckt (b : Beschraenkung) : Wertung :=
  Wertung.und (Wertung.und (Wertung.nicht b.wesensgehaltBeeintraechtigt) b.oeffentlichesInteresse) (Wertung.nicht b.willkuerlichOderUnverhaeltnismaessig)

/-- Prüft eine gesetzliche Beschränkung des Rechts auf Eheschließung nach dem Maßstab von G81/2026: `gewahrt`, wenn die drei Wertungen im Sinn des Rechtssatzes entschieden sind; `verletzt`, wenn eine feststehend nicht passt
    (Wesensgehalt: Wortlaut des Rechtssatzes; die beiden anderen: Umkehrschluss, siehe Kopf); sonst `offen`. -/
def pruefeRegelung (b : Beschraenkung) : Ergebnis :=
  match b.gedeckt with
  | .ja => .gewahrt
  | .nein => .verletzt
  | .offen => .offen

/-- Prüft die Verweigerung der Eheschließung gegenüber einer Person des angegebenen Alters auf Grund einer gesetzlichen Beschränkung: Ohne heiratsfähiges Alter ist Art 12 nicht anwendbar (`nichtAnwendbar`),
    sonst gilt der Maßstab des Rechtssatzes. **`nichtAnwendbar` ist ein Schluss des Modells** aus den Sätzen des Rechtssatzes (Anwendbarkeit auf das „heiratsfähige Alter“ beschränkt, Volljährigkeit als nationale Festlegung), nicht der Wortlaut des VfGH (siehe Kopf). -/
def pruefe (alter : Nat) (b : Beschraenkung) : Ergebnis :=
  if heiratsfaehigesAlter alter = false then .nichtAnwendbar else pruefeRegelung b

/-- Die Wertungen, die der VfGH in G81/2026 für die Altersgrenze des § 1 EheG getroffen hat: kein Eingriff in den Wesensgehalt (die Regelung „schiebt bloß den Zeitpunkt auf“), öffentliches Interesse (Schutz Minderjähriger vor zu früher Heirat,
    Verhinderung von Kinder- und Zwangsheiraten), nicht willkürlich oder unverhältnismäßig. **Das sind die Wertungen des VfGH in der Übersetzung des Modells**: Der Rechtssatz sagt, der Gesetzgeber überschreite „seinen durch Art12 EMRK eingeräumten Gestaltungsspielraum“ nicht und es sei „nicht zu beanstanden“,
    dass auf die Volljährigkeit abgestellt werde; „Wesensgehalt“ und „willkürlich oder unverhältnismäßig“ nennt er nur als Maßstab, nicht als Ergebnis zu § 1 EheG (zum Wesensgehalt nur: Die Regelung „schiebt bloß den Zeitpunkt auf“). Keine Aussage des Modells über die Rechtslage. -/
def g81_2026 : Beschraenkung :=
  { wesensgehaltBeeintraechtigt := .nein, oeffentlichesInteresse := .ja, willkuerlichOderUnverhaeltnismaessig := .nein }

/-- **Gewahrt nur bei drei entschiedenen Wertungen:** `pruefeRegelung` ist `gewahrt` genau dann, wenn der Wesensgehalt nicht beeinträchtigt ist, ein öffentliches Interesse besteht und die Beschränkung weder willkürlich noch unverhältnismäßig ist. -/
theorem gewahrt_iff (b : Beschraenkung) :
    pruefeRegelung b = .gewahrt ↔
      (b.wesensgehaltBeeintraechtigt = .nein ∧ b.oeffentlichesInteresse = .ja ∧ b.willkuerlichOderUnverhaeltnismaessig = .nein) := by
  obtain ⟨a, c, d⟩ := b
  cases a <;> cases c <;> cases d <;> simp [pruefeRegelung, Beschraenkung.gedeckt, Wertung.und, Wertung.nicht]

/-- **Der Wesensgehalt schlägt Offen:** Beeinträchtigt die Regelung den Wesensgehalt (`ja`), ist sie `verletzt`, gleich wie die anderen Wertungen ausfallen (Wortlaut des Rechtssatzes). -/
theorem wesensgehalt_schlaegt_offen (b : Beschraenkung) (h : b.wesensgehaltBeeintraechtigt = .ja) :
    pruefeRegelung b = .verletzt := by
  obtain ⟨a, c, d⟩ := b
  simp only at h
  subst h
  cases c <;> cases d <;> simp [pruefeRegelung, Beschraenkung.gedeckt, Wertung.und, Wertung.nicht]

/-- **Offen ist nie „gewahrt“:** Ein offenes Ergebnis ist weder `gewahrt` noch `verletzt` noch `nichtAnwendbar`. -/
theorem offen_nie_gewahrt : Ergebnis.offen ≠ Ergebnis.gewahrt ∧ Ergebnis.offen ≠ Ergebnis.verletzt ∧ Ergebnis.offen ≠ Ergebnis.nichtAnwendbar := by
  refine ⟨?_, ?_, ?_⟩ <;> intro h <;> cases h

/-- **Entscheidet die Wertung nicht, bleibt die Prüfung offen:** Ein leerer Maßstab (alle Wertungen `offen`) ist `offen`, nie `gewahrt`. -/
theorem leer_ist_offen : pruefeRegelung ({} : Beschraenkung) = .offen := by decide

/-- **G81/2026:** Mit den Wertungen des VfGH ist die Altersgrenze des § 1 EheG `gewahrt`. -/
theorem g81_2026_gewahrt : pruefeRegelung g81_2026 = .gewahrt := by decide

/-- **Unter 18 ist Art 12 nach dem Modell nicht anwendbar:** Für 17 Jahre (die Altersgrenze liegt bei 18, `heiratsfaehigesAlter_iff`) ist das Ergebnis `nichtAnwendbar`, gleich wie der Maßstab ausfällt (folgt aus der Definition von `pruefe`; der Schluss aus dem Rechtssatz steht im Kopf). -/
theorem siebzehn_nichtAnwendbar (b : Beschraenkung) : pruefe 17 b = .nichtAnwendbar := by
  simp [pruefe, heiratsfaehigesAlter, minderjaehrig]

/-- Mit 18 Jahren ist Art 12 anwendbar: Das Ergebnis richtet sich nach dem Maßstab (hier mit den Wertungen des VfGH `gewahrt`, mit leerem Maßstab `offen`). -/
theorem achtzehn_anwendbar : pruefe 18 g81_2026 = .gewahrt ∧ pruefe 18 {} = .offen := by decide

/-- Beispiele für alle Ausgänge: nicht anwendbar, gewahrt, verletzt (Wesensgehalt beeinträchtigt, auch bei sonst offenen Wertungen), offen. -/
example : pruefe 16 g81_2026 = .nichtAnwendbar ∧ pruefe 40 g81_2026 = .gewahrt ∧
    pruefe 40 { wesensgehaltBeeintraechtigt := .ja } = .verletzt ∧ pruefe 40 {} = .offen := by decide

/-- Kein öffentliches Interesse feststehend: verletzt (Lesart: Umkehrschluss des Rechtssatzes), auch bei offenem Wesensgehalt. -/
example : pruefe 40 { oeffentlichesInteresse := .nein } = .verletzt := by decide

end AustrianLawLean.EMRK.Eheschliessung
