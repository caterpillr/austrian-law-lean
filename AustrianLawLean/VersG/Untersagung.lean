import AustrianLawLean.VersG.Anzeige
import AustrianLawLean.EMRK.Eingriff

/-!
# Untersagung, zuständige Behörde, Dringlichkeit, Beschwerde (§§ 6, 15, 16, 17, 18 VersG)

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. VersG (Gesetzesnummer 10000249): § 6 (`NOR40193088`, Abs 2 ab
23. 5. 2017), § 15 (`NOR12004663`), § 16 (`NOR40193090`), § 17 (`NOR12004665`), § 18 (`NOR40154784`).

Zitate:
* **§ 6 VersG:** „(1) Versammlungen, deren Zweck den Strafgesetzen zuwiderläuft oder deren Abhaltung die
  öffentliche Sicherheit oder das öffentliche Wohl gefährdet, sind von der Behörde zu untersagen. (2) Eine
  Versammlung, die der politischen Tätigkeit von Drittstaatsangehörigen dient und den anerkannten
  internationalen Rechtgrundsätzen und Gepflogenheiten oder den völkerrechtlichen Verpflichtungen, den
  demokratischen Grundwerten oder außenpolitischen Interessen der Republik Österreich zuwiderläuft, kann
  untersagt werden.“
* **§ 15 VersG:** „Die Anordnungen der §§ 13 und 14 gelten auch für öffentliche Aufzüge.“
* **§ 16 VersG:** „(1) Unter der in diesem Gesetz erwähnten Behörde ist in der Regel zu verstehen: a) an Orten,
  die zum Gebiet einer Gemeinde gehören, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster
  Instanz ist, die Landespolizeidirektion; b) am Sitze des Landeshauptmannes, wenn es sich dabei nicht um das
  Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist,
  handelt, die Landespolizeidirektion; c) an allen anderen Orten die Bezirksverwaltungsbehörde. (2) In den
  Fällen des § 6 Abs. 2 obliegt die Untersagung der Versammlung der Bundesregierung, wenn die beabsichtigte
  Teilnahme von Vertretern ausländischer Staaten und von Vertretern internationaler Organisationen oder anderer
  Völkerrechtssubjekte angezeigt wurde.“
* **§ 17 VersG:** „Bei dringender Gefahr für die öffentliche Ordnung und Sicherheit ist jedoch auch jede andere
  Behörde, die für deren Aufrechterhaltung zu sorgen hat, berechtigt, eine Versammlung, die gegen die
  Vorschriften dieses Gesetzes veranstaltet oder abgehalten wird, zu untersagen oder aufzulösen, wovon die nach
  § 16 zuständige Behörde immer sogleich zu verständigen ist.“
* **§ 18 VersG:** „Über Beschwerden gegen Bescheide nach diesem Bundesgesetz entscheidet das
  Landesverwaltungsgericht.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Keine Untersagungsfrist.** Das geltende VersG kennt keine Frist, binnen der die Behörde eine angezeigte
Versammlung untersagen müsste (RIS-Wortlaut aller 25 Bestimmungen am 11. 12. 2026 gelesen). Die frühere
Fassung des § 2 hatte 24 Stunden für die Anzeige (`Anzeige.lean`), nicht für die Untersagung. Das Modell
erfindet deshalb keine Untersagungsfrist; wer von einer 24-Stunden-Frist der Behörde liest, meint die alte
Anzeigefrist. Ob eine verspätete Untersagung rechtswidrig ist, regelt das Gesetz nicht (keine Entscheidung
gefunden).

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen.

* **Untersagung nur als ultima ratio.** VfGH 27. 11. 2025, E1446/2025 ua (Rechtssatz
  `JFR_20251127_25E01446_01`): „Die Untersagung einer Versammlung ist nur zulässig, wenn sie zur Erreichung der
  in Art11 Abs2 EMRK genannten Ziele zwingend notwendig ist. Sie kann stets nur ultima ratio sein.“ Dort war die
  Untersagung wegen der Gefährdung der öffentlichen Sicherheit zulässig (zeitliche Nähe zu einem Terroranschlag,
  Bereitschaft des Veranstalters, gegen einen bestimmten Spruch nicht einzuschreiten). Gleichlautend im
  Volltext VfGH 24. 9. 2025, E118/2025 (Rn 20 und 32, mit Verweis auf VfSlg 19.961/2015, 19.962/2015,
  20.413/2020); der Rechtssatz von E118/2025 (`JFR_20250924_25E00118_01`) enthält den Satz nicht.
* **Befürchtung allein genügt nicht, keine Auflagen.** VfGH 13. 9. 2013, B1443/2012 (Rechtssatz
  `JFR_20130913_12B01443_01`): „Die Behörde ist von sich aus nicht dazu berechtigt, eine ihr vorliegende
  Versammlungsanzeige zu modifizieren. Zudem sieht das VersammlungsG die bloß teilweise Untersagung einer
  Versammlung ebenso wenig vor wie die Vorschreibung behördlicher Auflagen. Allein der Umstand des Risikos von
  Auseinandersetzungen kann nicht ausreichen, eine geplante Versammlung zu untersagen […], andernfalls dies auf
  ein vorbeugendes Versammlungsverbot hinausliefe“. Selbst bei einem Risiko hätte die Behörde „abzuwägen,
  inwieweit Sicherheitsmaßnahmen ausreichen würden“.
* **Beschwerde nach dem Termin.** VfGH 7. 3. 2019, E3224/2018 (Rechtssatz `JFR_20190307_18E03224_01`): Das
  Verwaltungsgericht verkenne „den Kernbereich des Rechts auf Versammlungsfreiheit, der auch das Recht
  einschließt, die Untersagung einer Versammlung auf deren Rechtmäßigkeit überprüfen zu lassen“; „allein die
  Beschwerdeerhebung nach dem Termin einer untersagten Versammlung“ lasse die Beschwerdelegitimation nicht
  entfallen.
* **Ausländischer Veranstalter.** VfGH 9. 3. 2001, B333/99 (Rechtssatz `JFR_09989691_99B00333_01`): Der
  Schweizer Staatsangehörige „vermag sich auf die Verfassungsbestimmung des Art12 StGG nicht zu berufen. Für
  ihn kommt Art11 EMRK zum Tragen.“ Die Behörde hätte „im Wissen um die Staatsangehörigkeit des Veranstalters
  (Leiters)“ über die Anzeige bescheidmäßig entscheiden müssen.

## Spannungen

### § 6 Abs 1: zwingende Untersagung gegen Untersagung nur als zwingend notwendiges letztes Mittel
**Art:** Einschränkung

**Wortlaut:** § 6 Abs 1 VersG „Versammlungen, deren Zweck den Strafgesetzen zuwiderläuft oder deren
Abhaltung die öffentliche Sicherheit oder das öffentliche Wohl gefährdet, sind von der Behörde zu untersagen.“
(`NOR40193088`). Nach dem Wortlaut ist die Untersagung bei Vorliegen eines Grundes zwingend.

**Rechtsprechung:** VfGH E1446/2025 ua (ebenso E118/2025 im Volltext): „Die Untersagung einer Versammlung ist nur zulässig, wenn sie zur
Erreichung der in Art11 Abs2 EMRK genannten Ziele zwingend notwendig ist. Sie kann stets nur ultima ratio
sein.“ Die Abwägung kann also auch bei erfülltem Grund zur Unzulässigkeit führen.

**Modell:** Die Rechtsprechung liest § 6 Abs 1 verfassungskonform im Licht des Art 11 Abs 2 EMRK.
`untersagungNachWortlaut` ist `geboten`, sobald Abs 1 erfüllt ist; `untersagungNachRechtsprechung`
verlangt zusätzlich die Verhältnismäßigkeit. `grund_ja_unverhaeltnismaessig_spannung` zeigt den Unterschied.
Das Ergebnis der Eingriffsprüfung (`pruefeArt11`) folgt der Rechtsprechung.

## Befunde

* **Drei Ausgänge der Untersagung plus offen (`untersagung_alle_ausgaenge`):** Abs 1 erfüllt: `geboten`; nur
  Abs 2 erfüllt: `moeglich` („kann“, Ermessen); beide verneint: `keinGrund`; sonst `offen`. Ein offener Grund
  wird nie wie „geboten“ oder „kein Grund“ gelesen (`offen_ist_nie_geboten`).
* **Abs 2 ist nie eine Pflicht (`abs2_nie_geboten`):** Wer nur Abs 2 erfüllt, kann untersagt werden, muss aber
  nicht.
* **Behörde (`behoerde_beispiele`):** Landespolizeidirektion im Gebiet einer Gemeinde mit LPD als
  Sicherheitsbehörde und am Sitz des Landeshauptmannes, sonst Bezirksverwaltungsbehörde; bei § 6 Abs 2 und
  angezeigter Teilnahme ausländischer Vertreter die Bundesregierung.
* **Dringende Gefahr (`paragraph17_*`):** Die Notbefugnis jeder anderen Ordnungsbehörde setzt eine Versammlung
  „gegen die Vorschriften“, eine Ordnungsbehörde und dringende Gefahr voraus; die Verständigung der
  zuständigen Behörde ist eine Pflicht, nicht Voraussetzung der Befugnis (Lesart).
* **Eine versäumte Anzeige allein genügt nicht (`anzeigemangel_allein_traegt_nicht`):** Brücke zu
  `Anzeige.massnahmeNachRechtsprechung`; bei entschiedenen Wertungen stimmt die Wertungs-Fassung der Auflösung
  mit der Bool-Fassung überein (`aufloesung_stimmt_mit_lage_ueberein`).
* **Ohne Grund keine Grundlage (`ohne_grund_verletzt_art11`):** Steht fest, dass kein Untersagungsgrund nach § 6
  vorliegt (`keinGrund`), ist die Untersagung einer friedlichen Versammlung ohne gesetzliche Grundlage, bevor die
  Abwägung stattfindet. Ist der Grund nur offen, folgt daraus keine Verletzung.
* **Beschwerde (`beschwerde_*`):** Gegen Bescheide entscheidet das Landesverwaltungsgericht (§ 18); der Termin
  der untersagten Versammlung ändert an der Beschwerdelegitimation nichts (VfGH E3224/2018).

**Annahmen:** (1) „Zweck den Strafgesetzen zuwiderläuft“, die Gefährdung der öffentlichen Sicherheit oder des öffentlichen Wohls, die politische Tätigkeit von Drittstaatsangehörigen und das Zuwiderlaufen sind Wertungen (Eingabe, Voreinstellung
`offen`). (2) § 16 Abs 2 wird so gelesen, dass die Bundesregierung zuständig ist, wenn die Teilnahme **eines**
der genannten Völkerrechtssubjekte angezeigt wurde; der Wortlaut sagt „und von Vertretern internationaler
Organisationen oder anderer Völkerrechtssubjekte“, das ist eine Lesart, keine Entscheidung. (3) § 16 Abs 1
sagt „in der Regel“; Ausnahmen kennt das Modell nicht. (4) Ob § 6 Abs 2 mit Art 11 und Art 16 EMRK vereinbar
ist, wurde nicht untersucht.

## Nicht modelliert

* Verfahren der Untersagung im Einzelnen (Bescheid, Zustellung, Mitteilung an den Veranstalter), die
  Maßnahmenbeschwerde gegen die Auflösung (Art 130 B-VG, nicht gelesen), die Wirkung einer verspäteten
  Untersagung.
* Die Verhältnismäßigkeit der Untersagung (Wertung; Fall 7.2 und Fall 7.16), Teiluntersagung und Auflagen
  (VfGH B1443/2012: das Gesetz sieht beides nicht vor). Fall 7.2 Variante B nennt eine „Auflage“ als gelinderes
  Mittel; das passt nur zur Abwägung von Sicherheitsmaßnahmen, die B1443/2012 verlangt, nicht zu einer
  behördlichen Auflage im Rechtssinn, die das VersG nicht kennt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VersG.Untersagung

open Grundlagen.Wertung EMRK.Eingriff Anzeige

/-! ## § 6: Untersagungsgründe -/

/-- Die Lage für die Untersagung nach § 6. Alle Merkmale sind Wertungen mit der Voreinstellung `offen`. -/
structure Paragraph6 where
  /-- Abs 1: „deren Zweck den Strafgesetzen zuwiderläuft“. -/
  zweckStrafgesetzwidrig : Wertung := .offen
  /-- Abs 1: „deren Abhaltung die öffentliche Sicherheit oder das öffentliche Wohl gefährdet“. -/
  gefaehrdung : Wertung := .offen
  /-- Abs 2: Die Versammlung dient der politischen Tätigkeit von Drittstaatsangehörigen. -/
  politischeTaetigkeitDrittstaat : Wertung := .offen
  /-- Abs 2: Sie läuft den internationalen Rechtsgrundsätzen, den völkerrechtlichen Verpflichtungen, den
      demokratischen Grundwerten oder den außenpolitischen Interessen der Republik „zuwider“. -/
  laeuftZuwider : Wertung := .offen
  deriving Repr

/-- § 6 Abs 1: Zweck gegen die Strafgesetze oder Gefährdung (Kleene-„oder“). -/
def Paragraph6.abs1 (l : Paragraph6) : Wertung := Wertung.oder l.zweckStrafgesetzwidrig l.gefaehrdung

/-- § 6 Abs 2: politische Tätigkeit von Drittstaatsangehörigen und Zuwiderlaufen (Kleene-„und“). -/
def Paragraph6.abs2 (l : Paragraph6) : Wertung := Wertung.und l.politischeTaetigkeitDrittstaat l.laeuftZuwider

/-- Das Ergebnis der Prüfung nach § 6. `geboten`: Abs 1 („sind … zu untersagen“). `moeglich`: nur Abs 2
    („kann untersagt werden“, Ermessen). `keinGrund`: kein Grund nach § 6. `offen`: Das Modell weiß es nicht. -/
inductive Untersagung where
  | geboten
  | moeglich
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 6: Abs 1 ja → `geboten`; Abs 1 nein und Abs 2 ja → `moeglich`; beide nein → `keinGrund`; sonst `offen`.
    Ist Abs 1 offen, bleibt es offen, auch wenn Abs 2 erfüllt ist (es könnte `geboten` sein). -/
def untersagung (l : Paragraph6) : Untersagung :=
  match l.abs1 with
  | .ja => .geboten
  | .nein =>
    (match l.abs2 with
     | .ja => .moeglich
     | .nein => .keinGrund
     | .offen => .offen)
  | .offen => .offen

/-- Der Untersagungsgrund als Wertung für die gesetzliche Grundlage: `ja`, wenn die Untersagung geboten oder
    möglich ist; `nein` bei `keinGrund`; sonst `offen`. -/
def Untersagung.alsGrundlage : Untersagung → Wertung
  | .geboten => .ja
  | .moeglich => .ja
  | .keinGrund => .nein
  | .offen => .offen

/-- Lesart nach dem Wortlaut: Ist Abs 1 erfüllt, ist die Untersagung zulässig (und geboten). -/
def untersagungNachWortlaut (l : Paragraph6) : Wertung := l.abs1

/-- Lesart nach VfGH E1446/2025 ua (ebenso E118/2025): Der Grund trägt die Untersagung nur, wenn sie zudem zwingend notwendig
    (verhältnismäßig) ist. -/
def untersagungNachRechtsprechung (l : Paragraph6) (verhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und (untersagung l).alsGrundlage verhaeltnismaessig

/-- Genau dann geboten, wenn Abs 1 `ja` ist. -/
theorem geboten_iff (l : Paragraph6) : untersagung l = .geboten ↔ l.abs1 = .ja := by
  unfold untersagung
  cases h1 : l.abs1 <;> cases h2 : l.abs2 <;> simp

/-- Ein offener Grund ist nie „geboten“ und nie „kein Grund“: Offen sieht nicht aus wie ein Ergebnis. -/
theorem offen_ist_nie_geboten (l : Paragraph6) (h : l.abs1 = .offen) :
    untersagung l = .offen := by
  simp [untersagung, h]

/-- Abs 2 allein ist nie eine Pflicht: Wer nur Abs 2 erfüllt, kann untersagt werden, muss aber nicht. -/
theorem abs2_nie_geboten (l : Paragraph6) (h1 : l.abs1 = .nein) : untersagung l ≠ .geboten := by
  simp [untersagung, h1]
  cases l.abs2 <;> simp

/-- Alle vier Ausgänge werden erreicht. -/
theorem untersagung_alle_ausgaenge :
    untersagung { zweckStrafgesetzwidrig := .ja } = .geboten ∧
    untersagung { zweckStrafgesetzwidrig := .nein, gefaehrdung := .nein,
                  politischeTaetigkeitDrittstaat := .ja, laeuftZuwider := .ja } = .moeglich ∧
    untersagung { zweckStrafgesetzwidrig := .nein, gefaehrdung := .nein,
                  politischeTaetigkeitDrittstaat := .nein } = .keinGrund ∧
    untersagung {} = .offen := by
  decide

/-- Die Spannung: Ist ein Grund nach Abs 1 erfüllt, die Untersagung aber nicht verhältnismäßig, sagt der
    Wortlaut „zu untersagen“ (`ja`), die Rechtsprechung „nein“. -/
theorem grund_ja_unverhaeltnismaessig_spannung :
    untersagungNachWortlaut { gefaehrdung := .ja } = .ja ∧
    untersagungNachRechtsprechung { gefaehrdung := .ja } .nein = .nein := by
  decide

/-- Die Rechtsprechung greift nie weiter ein als der Wortlaut bei Abs 1: Ist die Untersagung nach der
    Rechtsprechung zulässig (`ja`) und Abs 2 nicht erfüllt, ist Abs 1 erfüllt. -/
theorem rechtsprechung_ja_dann_grund (l : Paragraph6) (v : Wertung) (h2 : l.abs2 ≠ .ja)
    (h : untersagungNachRechtsprechung l v = .ja) : untersagungNachWortlaut l = .ja := by
  unfold untersagungNachRechtsprechung untersagung untersagungNachWortlaut at *
  cases h1 : l.abs1 <;> cases h3 : l.abs2 <;> cases v <;> simp_all [Untersagung.alsGrundlage, Wertung.und]

/-! ## § 16: zuständige Behörde -/

/-- Wo die Versammlung stattfinden soll, soweit es für § 16 Abs 1 darauf ankommt. -/
structure Ort where
  /-- Gemeinde, für die die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist (lit a). -/
  lpdIstSicherheitsbehoerde : Bool
  /-- Sitz des Landeshauptmannes (lit b). -/
  sitzDesLandeshauptmannes : Bool
  deriving Repr

/-- Die Behörden des § 16. -/
inductive Behoerde where
  | landespolizeidirektion
  | bezirksverwaltungsbehoerde
  | bundesregierung
  deriving DecidableEq, Repr

/-- § 16 Abs 1: lit a und lit b die Landespolizeidirektion, sonst (lit c) die Bezirksverwaltungsbehörde. -/
def behoerdeAbs1 (o : Ort) : Behoerde :=
  if o.lpdIstSicherheitsbehoerde || o.sitzDesLandeshauptmannes then .landespolizeidirektion
  else .bezirksverwaltungsbehoerde

/-- § 16 Abs 2: Bei einer Untersagung nach § 6 Abs 2 und angezeigter Teilnahme von Vertretern ausländischer
    Staaten, internationaler Organisationen oder anderer Völkerrechtssubjekte (Lesart, siehe Annahme 2)
    obliegt sie der Bundesregierung. Sonst gilt Abs 1. -/
def zustaendigeBehoerde (o : Ort) (untersagungNachAbs2 teilnahmeAngezeigt : Bool) : Behoerde :=
  if untersagungNachAbs2 && teilnahmeAngezeigt then .bundesregierung else behoerdeAbs1 o

/-- Die Bundesregierung ist nur bei Abs 2 und angezeigter Teilnahme zuständig. -/
theorem bundesregierung_nur_abs2 (o : Ort) (a b : Bool)
    (h : zustaendigeBehoerde o a b = .bundesregierung) : a = true ∧ b = true := by
  unfold zustaendigeBehoerde behoerdeAbs1 at h
  cases a <;> cases b
  · simp only [Bool.false_and, Bool.false_eq_true, ite_false] at h; split at h <;> cases h
  · simp only [Bool.false_and, Bool.false_eq_true, ite_false] at h; split at h <;> cases h
  · simp only [Bool.and_false, Bool.false_eq_true, ite_false] at h; split at h <;> cases h
  · exact ⟨rfl, rfl⟩

/-- Beispiele: Stadt mit LPD, Bezirkshauptstadt ohne LPD, Abs 2 mit angezeigter Teilnahme. -/
theorem behoerde_beispiele :
    zustaendigeBehoerde ⟨true, false⟩ false false = .landespolizeidirektion ∧
    zustaendigeBehoerde ⟨false, true⟩ false false = .landespolizeidirektion ∧
    zustaendigeBehoerde ⟨false, false⟩ false false = .bezirksverwaltungsbehoerde ∧
    zustaendigeBehoerde ⟨false, false⟩ true true = .bundesregierung ∧
    zustaendigeBehoerde ⟨false, false⟩ true false = .bezirksverwaltungsbehoerde := by
  decide

/-! ## § 17: dringende Gefahr -/

/-- § 17: Jede andere Behörde, die für die Aufrechterhaltung der öffentlichen Ordnung und Sicherheit zu sorgen
    hat, darf bei dringender Gefahr untersagen oder auflösen. `gegenVorschriften` ist eine Tatsache
    (Versammlung „gegen die Vorschriften dieses Gesetzes“), `ordnungsbehoerde` ebenso, die dringende Gefahr eine
    Wertung. `nein`, wenn eine der Tatsachen fehlt; `ja` nur, wenn beide vorliegen und die Gefahr `ja` ist. -/
def befugtNachParagraph17 (gegenVorschriften ordnungsbehoerde : Bool) (dringendeGefahr : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (gegenVorschriften && ordnungsbehoerde)) dringendeGefahr

/-- § 17 letzter Halbsatz: Die nach § 16 zuständige Behörde ist „immer sogleich“ zu verständigen. Das ist eine
    Pflicht nach einer getroffenen Maßnahme; ihr Unterbleiben nimmt der Befugnis nach dem Wortlaut nichts
    (Lesart, keine Entscheidung gefunden). -/
def verstaendigungspflicht (massnahmeGetroffen : Bool) : Bool := massnahmeGetroffen

/-- Ohne dringende Gefahr keine Befugnis nach § 17. -/
theorem paragraph17_ohne_gefahr (g o : Bool) : befugtNachParagraph17 g o .nein = .nein := by
  cases g <;> cases o <;> rfl

/-- Ohne Versammlung gegen die Vorschriften oder ohne Ordnungsbehörde keine Befugnis, wie die Gefahr
    auch eingeschätzt wird. -/
theorem paragraph17_ohne_voraussetzung (g o : Bool) (d : Wertung) (h : (g && o) = false) :
    befugtNachParagraph17 g o d = .nein := by
  cases d <;> simp [befugtNachParagraph17, h, Wertung.ofBool, Wertung.und]

/-- Eine offene Gefahr ergibt eine offene Befugnis, nie „befugt“. -/
theorem paragraph17_offen :
    befugtNachParagraph17 true true .offen = .offen := by decide

/-- Alle Voraussetzungen und dringende Gefahr: befugt. -/
theorem paragraph17_befugt : befugtNachParagraph17 true true .ja = .ja := by decide

/-! ## § 13 Abs 2, § 15: Auflösung (Wertungsfassung) -/

/-- Die Lage für die Auflösung, mit Wertungen statt `Bool` (zu `Anzeige.Lage`). Die versäumte Anzeige ist eine
    Tatsache; Gefährdung eines Schutzguts des Art 11 Abs 2 EMRK, gesetzwidrige Vorgänge und bedrohender Charakter
    sind Wertungen (Voreinstellung `offen`). -/
structure Aufloesung where
  /-- Die Versammlung wird wegen versäumter oder mangelhafter Anzeige gegen die Vorschriften veranstaltet. -/
  anzeigeMangel : Bool
  /-- Ohne die Maßnahme wäre ein Schutzgut des Art 11 Abs 2 EMRK gefährdet (VfGH B2229/94). -/
  schutzgutGefaehrdet : Wertung := .offen
  /-- § 13 Abs 2: gesetzwidrige Vorgänge in der Versammlung. -/
  gesetzwidrigeVorgaenge : Wertung := .offen
  /-- § 13 Abs 2: die Versammlung nimmt einen die öffentliche Ordnung bedrohenden Charakter an. -/
  bedrohenderCharakter : Wertung := .offen
  deriving Repr

/-- Auflösung nach der Rechtsprechung (VfGH B2229/94, VwGH 98/01/0213): Der Anzeigemangel trägt sie nur
    zusammen mit der Gefährdung eines Schutzguts; § 13 Abs 2 bleibt unberührt. Nach § 15 gilt das auch für
    öffentliche Aufzüge. -/
def aufloesungNachRechtsprechung (a : Aufloesung) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool a.anzeigeMangel) a.schutzgutGefaehrdet)
    (Wertung.oder a.gesetzwidrigeVorgaenge a.bedrohenderCharakter)

/-- Die Wertungsfassung aus der Bool-Lage von `Anzeige.Lage`. -/
def Aufloesung.ofLage (l : Lage) : Aufloesung :=
  { anzeigeMangel := l.anzeigeMangel, schutzgutGefaehrdet := Wertung.ofBool l.schutzgutGefaehrdet,
    gesetzwidrigeVorgaenge := Wertung.ofBool l.gesetzwidrigeVorgaenge,
    bedrohenderCharakter := Wertung.ofBool l.bedrohenderCharakter }

/-- Brücke: Bei entschiedenen Wertungen stimmt die Wertungsfassung mit `Anzeige.massnahmeNachRechtsprechung`
    überein. -/
theorem aufloesung_stimmt_mit_lage_ueberein (l : Lage) :
    aufloesungNachRechtsprechung (Aufloesung.ofLage l) = Wertung.ofBool (massnahmeNachRechtsprechung l) := by
  obtain ⟨a, b, c, d⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- Eine versäumte Anzeige allein trägt die Auflösung nicht: Ist ein Schutzgut nicht gefährdet und sind die
    Voraussetzungen des Abs 2 verneint, steht `nein` fest (VfGH B2229/94). -/
theorem anzeigemangel_allein_traegt_nicht :
    aufloesungNachRechtsprechung
      { anzeigeMangel := true, schutzgutGefaehrdet := .nein, gesetzwidrigeVorgaenge := .nein,
        bedrohenderCharakter := .nein } = .nein := by
  decide

/-- Ist das Schutzgut offen, ist auch die Auflösung offen, nie `ja`. -/
theorem anzeigemangel_schutzgut_offen :
    aufloesungNachRechtsprechung
      { anzeigeMangel := true, schutzgutGefaehrdet := .offen, gesetzwidrigeVorgaenge := .nein,
        bedrohenderCharakter := .nein } = .offen := by
  decide

/-! ## § 18: Beschwerde -/

/-- Wogegen sich der Rechtsbehelf richtet. -/
inductive Akt where
  | bescheid
  | verfahrensfreieMassnahme
  deriving DecidableEq, Repr

/-- Wer entscheidet. -/
inductive Zustaendigkeit where
  | landesverwaltungsgericht
  | nichtInParagraph18Geregelt
  deriving DecidableEq, Repr

/-- § 18: „Über Beschwerden gegen Bescheide nach diesem Bundesgesetz entscheidet das Landesverwaltungsgericht.“
    Für verfahrensfreie Maßnahmen (etwa die Auflösung) sagt § 18 nichts; das Modell behauptet dazu nichts. -/
def beschwerdeGericht : Akt → Zustaendigkeit
  | .bescheid => .landesverwaltungsgericht
  | .verfahrensfreieMassnahme => .nichtInParagraph18Geregelt

/-- Beschwerdelegitimation gegen die Untersagung: Wer betroffen ist, bleibt legitimiert, auch wenn der Termin
    der untersagten Versammlung verstrichen ist (VfGH E3224/2018). **Setzung des Modells:** Die Funktion gibt
    nur `betroffen` zurück; wer betroffen ist, ist eine Eingabe. -/
def beschwerdelegitimiert (betroffen : Bool) (_terminVerstrichen : Bool) : Bool := betroffen

/-- Der verstrichene Termin ändert an der Beschwerdelegitimation nichts (folgt aus der Setzung, `rfl`). -/
theorem beschwerde_termin_aendert_nichts (b t t' : Bool) :
    beschwerdelegitimiert b t = beschwerdelegitimiert b t' := rfl

/-- Gegen Bescheide entscheidet das Landesverwaltungsgericht. -/
theorem beschwerde_bescheid_lvwg : beschwerdeGericht .bescheid = .landesverwaltungsgericht := rfl

/-! ## Brücke zur Eingriffsschablone -/

/-- Eine Untersagung als Eingriff in Art 11 EMRK. Die Wertungen haben die Voreinstellung `offen`. -/
structure Untersagungsbescheid where
  /-- Die Lage nach § 6. -/
  lage : Paragraph6 := {}
  /-- Die Versammlung ist friedlich (Art 11 Abs 1 EMRK): Wertung. -/
  friedlich : Wertung := .offen
  /-- Das Ziel, auf das die Behörde die Untersagung stützt. -/
  genanntesZiel : Option Ziel := none
  /-- Dient die Untersagung tatsächlich diesem Ziel? -/
  zielVerfolgt : Wertung := .offen
  /-- Die Untersagung ist zwingend notwendig (ultima ratio): Wertung. -/
  verhaeltnismaessig : Wertung := .offen

/-- Der Sachverhalt für die Schablone: Die Untersagung ist der Eingriff, die gesetzliche Grundlage folgt aus
    § 6. -/
def Untersagungsbescheid.sachverhalt (u : Untersagungsbescheid) : Sachverhalt Ziel :=
  { schutzbereich := u.friedlich, eingriff := true,
    gesetzlicheGrundlage := (untersagung u.lage).alsGrundlage, ziel := u.genanntesZiel,
    zielVerfolgt := u.zielVerfolgt, verhaeltnismaessig := u.verhaeltnismaessig }

/-- Prüfung nach Art 11 EMRK. -/
def Untersagungsbescheid.pruefeArt11 (u : Untersagungsbescheid) : Ergebnis :=
  pruefe art11 u.sachverhalt

/-- Steht fest, dass kein Untersagungsgrund nach § 6 vorliegt (`keinGrund`), ist die Untersagung einer
    friedlichen Versammlung ohne gesetzliche Grundlage, bevor die Abwägung stattfindet. Bei offenem Grund
    sagt der Satz nichts. -/
theorem ohne_grund_verletzt_art11 (u : Untersagungsbescheid) (hf : u.friedlich = .ja)
    (hg : untersagung u.lage = .keinGrund) :
    u.pruefeArt11 = .verletzt .keineGesetzlicheGrundlage := by
  apply ohne_grundlage_verletzt
  · simpa [Untersagungsbescheid.sachverhalt] using hf
  · rfl
  · simp [Untersagungsbescheid.sachverhalt, hg, Untersagung.alsGrundlage]

/-- Ist der Untersagungsgrund offen, ist die Untersagung nie als gerechtfertigt ausgewiesen. -/
theorem offener_grund_nie_gerechtfertigt (u : Untersagungsbescheid) (h : untersagung u.lage = .offen) :
    u.pruefeArt11 ≠ .gerechtfertigt := by
  intro hg
  have := ((gerechtfertigt_iff art11 u.sachverhalt).1 hg).2.2.1
  simp [Untersagungsbescheid.sachverhalt, h, Untersagung.alsGrundlage] at this

/-- Mit Grund, Ziel aus dem Katalog und verneinter Notwendigkeit ist die Untersagung unverhältnismäßig
    (VfGH E1446/2025 ua: nur zulässig, wenn zwingend notwendig). -/
theorem grund_aber_nicht_notwendig (u : Untersagungsbescheid) (hf : u.friedlich = .ja)
    (hg : untersagung u.lage = .geboten) (hz : u.genanntesZiel = some .oeffentlicheSicherheit)
    (hv : u.zielVerfolgt = .ja) (hn : u.verhaeltnismaessig = .nein) :
    u.pruefeArt11 = .verletzt .unverhaeltnismaessig := by
  have := entscheidet_verhaeltnismaessig art11 u.sachverhalt .oeffentlicheSicherheit
    (by simpa [Untersagungsbescheid.sachverhalt] using hf) rfl
    (by simp [Untersagungsbescheid.sachverhalt, hg, Untersagung.alsGrundlage])
    (by simpa [Untersagungsbescheid.sachverhalt] using hz) (by simp [art11])
    (by simpa [Untersagungsbescheid.sachverhalt] using hv)
  exact this.2.1 (by simpa [Untersagungsbescheid.sachverhalt] using hn)

/-- Beispiel: Gefährdung festgestellt, Ziel öffentliche Sicherheit, Untersagung zwingend notwendig:
    gerechtfertigt (Muster von VfGH E1446/2025 ua). -/
def beispielGefaehrdung : Untersagungsbescheid :=
  { lage := { gefaehrdung := .ja }, friedlich := .ja, genanntesZiel := some .oeffentlicheSicherheit,
    zielVerfolgt := .ja, verhaeltnismaessig := .ja }

/-- Dasselbe ohne Notwendigkeit, ohne Grund und mit offenem Grund: drei verschiedene Ergebnisse. -/
theorem untersagung_ergebnisse :
    beispielGefaehrdung.pruefeArt11 = .gerechtfertigt ∧
    { beispielGefaehrdung with verhaeltnismaessig := .nein }.pruefeArt11 = .verletzt .unverhaeltnismaessig ∧
    { beispielGefaehrdung with lage := { gefaehrdung := .nein, zweckStrafgesetzwidrig := .nein,
                                         politischeTaetigkeitDrittstaat := .nein } }.pruefeArt11
      = .verletzt .keineGesetzlicheGrundlage ∧
    { beispielGefaehrdung with lage := {} }.pruefeArt11 = .offen .gesetzlicheGrundlage := by
  decide

end AustrianLawLean.VersG.Untersagung
