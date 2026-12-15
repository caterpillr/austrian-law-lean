import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Jagdgesetz 2004: Jagdkarte, Jagdgastkarte und Verweigerung (§§ 27, 27a, 28, 29)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 15. Dezember 2026 (RIS-Abruf vom 15. 12. 2026). Tiroler Jagdgesetz 2004
(TJG 2004, Gesetzesnummer 10000088, StF LGBl. Nr. 41/2004). Dokumentnummern der Einzelbestimmungen (RIS, Liste vom 15. 12. 2026, mit Beginn der geltenden Fassung): § 27 `LTI40050100`
(01.01.2024), § 27a `LTI40042042` (01.01.2019), § 28 `LTI40050102` (01.01.2024), § 29 `LTI40037560` (01.10.2015).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 28 Abs 1:** „Eine Tiroler Jagdkarte darf nur an Personen ausgestellt werden, die das 18. Lebensjahr, im Fall von in
  Ausbildung zum Berufsjäger stehenden Personen das 16. Lebensjahr, vollendet haben, und a) den Mitgliedsbeitrag nach § 57
  Abs. 4 beim Tiroler Jägerverband vollständig eingezahlt haben, b) jagdlich geeignet sind und c) über Kenntnisse in Erster
  Hilfe verfügen.“
* **§ 27 Abs 2:** „Die Tiroler Jagdkarte ist für das Gebiet des Landes Tirol gültig. Sie ist unabhängig vom Zeitpunkt ihrer
  Ausstellung nur mit Gültigkeit für das jeweilige Jagdjahr auszustellen.“
* **§ 27a Abs 2:** „Jagdgastkarten dürfen nur an Personen ausgegeben werden, die das 18. Lebensjahr vollendet haben und a)
  eine für das laufende Jagdjahr gültige Jagdkarte eines anderen Landes besitzen oder b) eine gültige ausländische
  Jagdberechtigung besitzen.“
* **§ 27a Abs 5:** „Die Jagdgastkarte ist nur für die Dauer von zwei Wochen ab dem Tag ihrer Ausfolgung an die berechtigte
  Person und nur für die darin bezeichneten Jagdgebiete gültig.“
* **§ 29 Abs 1 lit a:** „Personen, die nicht als verlässlich im Sinn des § 8 des Waffengesetzes 1996 anzusehen sind, Personen,
  denen der Besitz von Waffen und Munition nach § 12 Abs. 1 des Waffengesetzes 1996 verboten wurde, und Personen, deren
  bisheriges Verhalten besorgen lässt, dass sie die öffentliche Sicherheit gefährden werden;“
* **§ 29 Abs 1 lit b:** „Personen, die wiederholt wegen Übertretung jagdrechtlicher Vorschriften bestraft worden sind,
  mindestens für ein Jahr, längstens jedoch für drei Jahre, gerechnet vom Eintritt der Rechtskraft der zuletzt ergangenen
  Entscheidung;“
* **§ 29 Abs 1 lit c:** „Personen, denen durch eine Entscheidung nach § 70 Abs. 5 die Fähigkeit, eine Tiroler Jagdkarte zu
  erlangen, abgesprochen wurde, für die in der Entscheidung festgesetzte Dauer;“
* **§ 29 Abs 1 lit d:** „Personen, die von einem ordentlichen Gericht wegen Eingriffes in ein fremdes Jagdrecht (§§ 137 ff
  StGB) verurteilt wurden, mindestens für ein Jahr, längstens jedoch für sechs Jahre, gerechnet vom Eintritt der Rechtskraft
  des Urteiles;“
* **§ 29 Abs 1 lit e:** „Personen, über die mit einer rechtskräftigen Disziplinarentscheidung die Ordnungsstrafe des strengen
  Verweises nach § 64 Abs. 3 lit. c verhängt wurde, mindestens für ein Jahr, längstens jedoch für sechs Jahre, gerechnet vom
  Eintritt der Rechtskraft der Entscheidung;“
* **§ 29 Abs 1 lit f:** „Personen, denen in einem anderen Land oder in einem anderen Staat mangels Verlässlichkeit die
  Ausstellung einer Jagdkarte oder einer ähnlichen Befugnis, die zur Jagdausübung berechtigt, verweigert oder die Jagdkarte
  oder eine ähnliche Befugnis entzogen wurde, mindestens für ein Jahr, längstens jedoch für drei Jahre, gerechnet vom Eintritt
  der Rechtskraft der Entscheidung.“
* **§ 29 Abs 1 letzte Sätze:** „Bei der Bemessung der Dauer der Versagung nach lit. b, d, e und f ist auf die Art und Schwere
  der verwirklichten Handlungen oder Unterlassungen […] Bedacht zu nehmen. Die Ausstellung der Tiroler Jagdkarte ist jedoch
  ungeachtet der Verwirklichung eines Tatbestandes nach lit. b, d, e oder f nicht zu versagen, wenn die Versagung aufgrund der
  Geringfügigkeit der verwirklichten Handlungen oder Unterlassungen außer Verhältnis zu den negativen Folgen der Versagung für
  den Antragsteller stünde.“
* **§ 29 Abs 2:** „Wenn der Mangel auch nur einer der Voraussetzungen nach § 28 oder eine der im Abs. 1 angeführten Tatsachen
  erst nach Ausstellung der Tiroler Jagdkarte eingetreten ist, hat die Bezirksverwaltungsbehörde die Tiroler Jagdkarte für
  ungültig zu erklären und einzuziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS-Suche nach „Jagdkarte“ mit Land Tirol, Vwgh (15. 12. 2026). Gelesen und verwendet:
* **VwGH Ro 2014/03/0072** (ECLI:AT:VWGH:2014:RO2014030072.J01): Nach § 29 Tir JagdG 2004 komme es allein darauf an, dass die
  Person „wiederholt wegen Übertretungen des Tir JagdG 2004 bestraft“ wurde; in welcher „Funktion“ die Übertretung erfolgte, sei
  „nach dem klaren Gesetzeswortlaut nicht von Bedeutung“. Das bestätigt den Wortlaut von lit b und ist deshalb nur Quelle, kein
  Rechtsprechungssatz im Sinn von AGENTS.md.

## Befunde

* **Feststehender Verweigerungsgrund schlägt offene Wertung (`waffenverbot_schlaegt_offen`, `wiederholt_schlaegt_offen`):** Liegt
  eine Tatsache der lit b, d, e oder f fest und ist die Geringfügigkeit ausdrücklich verneint, ist die Jagdkarte `nein`, auch
  wenn die Verlässlichkeit nach lit a offen ist. Bleibt die Geringfügigkeit offen, bleibt auch die Karte offen; lit c wirkt ohne
  diese Klausel (`faehigkeit_nein`).
* **Die Altersgrenze hängt vom Ausbildungsstand ab (`grenze_18`, `grenze_16_berufsjaeger`):** Ohne Ausbildung zum Berufsjäger gilt 18, mit
  ihr 16 Jahre. Unter 16 scheidet beides aus (`unter_sechzehn_nein_immer`).
* **Die Geringfügigkeit macht die Versagung nach lit b, d, e, f unwirksam (`geringfuegig_keine_versagung`, `geringfuegig_nur_bdef`):**
  Steht sie fest, wird die Karte bei lit b, d, e, f nicht versagt; bei lit a und c bleibt die Versagung.
* **Gastkarte nur ab 18 und mit Jagdkarte oder ausländischer Berechtigung (`gast_grenze`, `gast_unter_18_nein`):** Die Karte hat 14 Tage
  Geltung (`gastDauerTage`).

**Annahmen:** Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. Die Wertungen (lit a: „nicht als verlässlich“, „besorgen
lässt“; die Geringfügigkeit) hat der Aufrufer zu entscheiden; das Modell wertet sie nicht. Die Ausbildung zum Berufsjäger ist
Tatsache. Die Dauer nach lit b, d, e und f ist als Spanne gemodelt (`Dauer`), die Wahl innerhalb der Spanne nicht.
Lesart: Die Einziehung nach § 29 Abs 2 folgt einem Mangel nach § 28 oder einem Grund nach Abs 1 (`einzuziehen`);
die Dauer rechnet das Gesetz ab Rechtskraft der Entscheidung über die Ungültigerklärung (nicht modelliert).

## Nicht modelliert

* Die Dauer des lit c (Entscheidung nach § 70 Abs 5) und des lit a (keine Dauer im Gesetz), das Verfahren nach § 29 Abs 3
  (Mitteilung durch die Gerichte) und die Ausstellung der Jagdkarte nach § 27 Abs 1 (Zuständigkeit), Abs 3 (Jagdjahr, Einzahlung
  bis 30. Juni), Abs 4 (Mitteilungen des Jägerverbandes) und Abs 5 (Verordnung).
* Die Gastkarte nach § 27a Abs 3 (Haftpflicht, Entgelt), Abs 4 (Vermerke), § 27b (Verzeichnis und Auskünfte).
* Die Jungjägerprüfung nach § 28a (Ausbildungslehrgang, Prüfungskommission, Wiederholung) und die Eignungsnachweise nach § 28
  Abs 2 lit a bis f (als Tatsache „jagdlich geeignet“ übernommen).
* Ob die Erste-Hilfe-Kenntnisse nach § 28 Abs 3 lit a genügen (Verordnung der Landesregierung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TirJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 28 Abs 1: Mindestalter für die Tiroler Jagdkarte (vollendetes 18. Lebensjahr). -/
def mindestalter : Nat := 18

/-- § 28 Abs 1: Mindestalter für Personen in Ausbildung zum Berufsjäger (vollendetes 16. Lebensjahr). -/
def mindestalterBerufsjaeger : Nat := 16

/-- § 27a Abs 2: Mindestalter für die Jagdgastkarte (vollendetes 18. Lebensjahr). -/
def mindestalterGast : Nat := 18

/-- § 27a Abs 5: Geltungsdauer der Jagdgastkarte in Tagen (zwei Wochen ab Ausfolgung). -/
def gastDauerTage : Nat := 14

/-- Spanne der Versagungsdauer in Jahren, wie sie das Gesetz für eine Tatsache vorgibt. -/
structure Dauer where
  /-- Untergrenze in Jahren. -/
  untergrenze : Nat
  /-- Obergrenze in Jahren. -/
  obergrenze : Nat
  deriving Repr

/-- § 29 Abs 1 lit b: wiederholte jagdrechtliche Übertretung, mindestens ein, längstens drei Jahre. -/
def dauerLitB : Dauer := ⟨1, 3⟩

/-- § 29 Abs 1 lit d: Eingriff in fremdes Jagdrecht, mindestens ein, längstens sechs Jahre. -/
def dauerLitD : Dauer := ⟨1, 6⟩

/-- § 29 Abs 1 lit e: strenger Verweis, mindestens ein, längstens sechs Jahre. -/
def dauerLitE : Dauer := ⟨1, 6⟩

/-- § 29 Abs 1 lit f: Verweigerung oder Entziehung in einem anderen Land oder Staat, mindestens ein, längstens drei Jahre. -/
def dauerLitF : Dauer := ⟨1, 3⟩

/-- Die Tatsachen und Wertungen über eine Bewerberin oder einen Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 28 Abs 1: Person steht in Ausbildung zum Berufsjäger. -/
  berufsjaegerAusbildung : Bool
  /-- § 28 Abs 1 lit a: Mitgliedsbeitrag vollständig eingezahlt. -/
  beitragEingezahlt : Bool
  /-- § 28 Abs 1 lit b und Abs 2: jagdliche Eignung nachgewiesen. -/
  jagdlicheEignung : Bool
  /-- § 28 Abs 1 lit c: Kenntnisse in Erster Hilfe. -/
  ersteHilfe : Bool
  /-- § 29 Abs 1 lit a, erster Teil: Besitz von Waffen und Munition verboten (§ 12 Abs 1 WaffG). -/
  waffenverbot : Bool
  /-- § 29 Abs 1 lit a, erster Teil: „nicht als verlässlich im Sinn des § 8 des Waffengesetzes 1996“ (Wertung). -/
  unzuverlaessigWaffG : Wertung
  /-- § 29 Abs 1 lit a, letzter Teil: bisheriges Verhalten lässt besorgen, dass die öffentliche Sicherheit gefährdet wird (Wertung). -/
  gefahrVerhalten : Wertung
  /-- § 29 Abs 1 lit b: wiederholt wegen jagdrechtlicher Übertretung bestraft. -/
  wiederholtJagdUebertretung : Bool
  /-- § 29 Abs 1 lit c: Fähigkeit zum Erwerb einer Jagdkarte durch Entscheidung nach § 70 Abs 5 abgesprochen. -/
  faehigkeitAbgesprochen : Bool
  /-- § 29 Abs 1 lit d: Verurteilung wegen Eingriffs in fremdes Jagdrecht (§§ 137 ff StGB). -/
  eingriffFremdesJagdrecht : Bool
  /-- § 29 Abs 1 lit e: rechtskräftig der strenge Verweis nach § 64 Abs 3 lit c. -/
  strengerVerweis : Bool
  /-- § 29 Abs 1 lit f: in einem anderen Land oder Staat mangels Verlässlichkeit verweigert oder entzogen. -/
  auslandsEntzug : Bool
  /-- § 29 Abs 1 letzter Satz: Geringfügigkeit, die Versagung stünde außer Verhältnis (Wertung). -/
  geringfuegig : Wertung
  deriving Repr

/-- § 28 Abs 1: Die Tatsachen der Ausstellung. Das Mindestalter ist 16 nur für Personen in Ausbildung zum Berufsjäger. -/
def voraussetzungen (b : Bewerber) : Bool :=
  (if b.berufsjaegerAusbildung then mindestalterBerufsjaeger else mindestalter) ≤ b.lebensjahre
    && b.beitragEingezahlt && b.jagdlicheEignung && b.ersteHilfe

/-- § 29 Abs 1 lit a: Waffenverbot oder feststehende Verlässlichkeitsfrage; ein Waffenverbot ist `ja`. -/
def grundA (b : Bewerber) : Wertung :=
  oder (ofBool b.waffenverbot) (oder b.unzuverlaessigWaffG b.gefahrVerhalten)

/-- § 29 Abs 1 lit c: Fähigkeit abgesprochen. -/
def grundC (b : Bewerber) : Wertung := ofBool b.faehigkeitAbgesprochen

/-- § 29 Abs 1 lit b, d, e, f: feststehende Tatsache, aber nicht, wenn die Geringfügigkeit feststeht. -/
def grundBDEF (b : Bewerber) : Wertung :=
  und (ofBool (b.wiederholtJagdUebertretung || b.eingriffFremdesJagdrecht || b.strengerVerweis || b.auslandsEntzug))
    (nicht b.geringfuegig)

/-- § 29 Abs 1: Die Ausstellung ist zu verweigern (`ja`), nicht zu verweigern (`nein`) oder offen. Ein feststehender
    Grund schlägt offene Wertungen, daher steht `ja` auch dann fest, wenn lit a offen ist. -/
def verweigert (b : Bewerber) : Wertung := oder (grundA b) (oder (grundC b) (grundBDEF b))

/-- § 27 Abs 1 bis § 29: Die Jagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. Fehlt eine
    Voraussetzung nach § 28 fest, ist das Ergebnis `nein`. -/
def ausstellbar (b : Bewerber) : Wertung := und (ofBool (voraussetzungen b)) (nicht (verweigert b))

/-- § 29 Abs 2: Fehlt nach der Ausstellung eine Voraussetzung nach § 28 oder tritt ein Grund nach Abs 1 ein, ist die Karte für
    ungültig zu erklären und einzuziehen (`ja`, wenn ein Mangel feststeht). -/
def einzuziehen (b : Bewerber) : Wertung := oder (ofBool (!voraussetzungen b)) (verweigert b)

/-- Musterperson für die Beispiele: alles erfüllt, keine Tatsache, Wertungen auf `nein` (kein Grund). -/
def beispiel (lebensjahre : Nat) : Bewerber where
  lebensjahre := lebensjahre
  berufsjaegerAusbildung := false
  beitragEingezahlt := true
  jagdlicheEignung := true
  ersteHilfe := true
  waffenverbot := false
  unzuverlaessigWaffG := nein
  gefahrVerhalten := nein
  wiederholtJagdUebertretung := false
  faehigkeitAbgesprochen := false
  eingriffFremdesJagdrecht := false
  strengerVerweis := false
  auslandsEntzug := false
  geringfuegig := nein

/-- § 28 Abs 1: Ohne Ausbildung zum Berufsjäger scheidet die Karte unter 18 aus, auch ohne jeden Grund. -/
theorem unter_18_nein (b : Bewerber) (h : b.lebensjahre < 18) (hb : b.berufsjaegerAusbildung = false) :
    ausstellbar b = nein := by
  unfold ausstellbar voraussetzungen
  have h18 : ¬ (mindestalter ≤ b.lebensjahre) := by
    unfold mindestalter; omega
  simp [hb, h18, ofBool, und]

/-- § 28 Abs 1: Grenzen an 17 und 18 Jahren für eine Person ohne Ausbildung (`ja` nur ab 18). -/
theorem grenze_18 : ausstellbar (beispiel 17) = nein ∧ ausstellbar (beispiel 18) = ja := by
  decide

/-- § 28 Abs 1: Die Berufsjägerausbildung senkt die Grenze auf 16 (Grenzen 15 und 16). -/
theorem grenze_16_berufsjaeger :
    ausstellbar { beispiel 15 with berufsjaegerAusbildung := true } = nein ∧
    ausstellbar { beispiel 16 with berufsjaegerAusbildung := true } = ja := by
  decide

/-- § 29 Abs 1 lit a: Ein Waffenverbot verweigert die Karte, auch wenn die Verlässlichkeit offen ist. -/
theorem waffenverbot_schlaegt_offen :
    ausstellbar { beispiel 30 with waffenverbot := true, unzuverlaessigWaffG := offen } = nein := by
  decide

/-- § 29 Abs 1 lit b: Eine feststehende wiederholte Bestrafung verweigert die Karte, auch wenn die Gefahr offen ist. -/
theorem wiederholt_schlaegt_offen :
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := true, gefahrVerhalten := offen } = nein := by
  decide

/-- § 29 Abs 1 letzter Satz: Steht die Geringfügigkeit fest, wird die Karte bei lit b, d, e, f nicht versagt. -/
theorem geringfuegig_keine_versagung :
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := true, geringfuegig := ja } = ja := by
  decide

/-- § 29 Abs 1 letzter Satz, Gegenstück: Ohne Geringfügigkeit verweigert der Eingriff die Karte. -/
theorem eingriff_ohne_geringfuegig :
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := true } = nein := by
  decide

/-- § 29 Abs 1 lit a: Offene Verlässlichkeit lässt die Karte offen (keine Tatsache, kein Grund entschieden). -/
theorem offen_bei_offener_verlaesslichkeit :
    ausstellbar { beispiel 30 with unzuverlaessigWaffG := offen } = offen := by
  decide

/-- § 29 Abs 1 lit c: Die Fähigkeit abgesprochen verweigert die Karte. -/
theorem faehigkeit_nein : ausstellbar { beispiel 30 with faehigkeitAbgesprochen := true } = nein := by
  decide

/-- § 29 Abs 1 lit b, d, e, f: Die Dauern sind Spannen mit Untergrenze ein Jahr und den Obergrenzen drei bzw. sechs Jahre. -/
theorem dauern_ordnung :
    dauerLitB.untergrenze = 1 ∧ dauerLitB.obergrenze = 3 ∧
    dauerLitD.untergrenze = 1 ∧ dauerLitD.obergrenze = 6 ∧
    dauerLitE.untergrenze = 1 ∧ dauerLitE.obergrenze = 6 ∧
    dauerLitF.untergrenze = 1 ∧ dauerLitF.obergrenze = 3 := by
  decide

/-- § 28 Abs 1: Unter 16 scheidet die Karte aus, mit oder ohne Ausbildung zum Berufsjäger. -/
theorem unter_sechzehn_nein_immer (b : Bewerber) (h : b.lebensjahre < 16) : ausstellbar b = nein := by
  have h16 : ¬ ((if b.berufsjaegerAusbildung then mindestalterBerufsjaeger else mindestalter) ≤ b.lebensjahre) := by
    unfold mindestalterBerufsjaeger mindestalter
    split <;> omega
  have hv : voraussetzungen b = false := by
    unfold voraussetzungen
    simp [h16]
  unfold ausstellbar
  rw [hv]
  rfl

/-- § 29 Abs 1 letzter Satz: Die Geringfügigkeit wirkt nur bei lit b, d, e, f; bei lit a (Waffenverbot) und c bleibt die Versagung. -/
theorem geringfuegig_nur_bdef :
    ausstellbar { beispiel 30 with waffenverbot := true, geringfuegig := ja } = nein ∧
    ausstellbar { beispiel 30 with faehigkeitAbgesprochen := true, geringfuegig := ja } = nein := by
  decide

/-- § 29 Abs 2: Fehlt der Beitrag nach der Ausstellung, ist die Karte einzuziehen, auch ohne Grund nach Abs 1. -/
theorem einziehen_bei_mangel : einzuziehen { beispiel 30 with beitragEingezahlt := false } = ja := by
  decide

/-! ## Jagdgastkarte (§ 27a) -/

/-- Die Tatsachen über eine Gastkarten-Bewerberin oder einen Gastkarten-Bewerber. Jedes Feld ist Pflicht. -/
structure Gast where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 27a Abs 2 lit a: gültige Jagdkarte eines anderen Landes für das laufende Jagdjahr. -/
  jagdkarteAnderesLand : Bool
  /-- § 27a Abs 2 lit b: gültige ausländische Jagdberechtigung. -/
  auslaendischeBerechtigung : Bool
  deriving Repr

/-- § 27a Abs 2: Die Gastkarte darf ausgegeben werden, wenn das Mindestalter erreicht ist und eine der beiden Berechtigungen vorliegt. -/
def gastkarte (g : Gast) : Bool :=
  mindestalterGast ≤ g.lebensjahre && (g.jagdkarteAnderesLand || g.auslaendischeBerechtigung)

/-- § 27a Abs 2: Unter 18 gibt es keine Gastkarte, auch mit Jagdkarte eines anderen Landes. -/
theorem gast_unter_18_nein (g : Gast) (h : g.lebensjahre < 18) : gastkarte g = false := by
  unfold gastkarte mindestalterGast
  have h18 : ¬ (18 ≤ g.lebensjahre) := by omega
  simp [h18]

/-- § 27a Abs 2: Grenze an 17 und 18 Jahren mit einer Berechtigung (Beispiele). -/
theorem gast_grenze :
    gastkarte { lebensjahre := 17, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = false ∧
    gastkarte { lebensjahre := 18, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = true := by
  decide

/-- § 27a Abs 2: Ohne eine der beiden Berechtigungen gibt es keine Gastkarte, auch mit 30 Jahren. -/
theorem gast_ohne_berechtigung_nein :
    gastkarte { lebensjahre := 30, jagdkarteAnderesLand := false, auslaendischeBerechtigung := false } = false := by
  decide

/-- § 27a Abs 5: Die Gastkarte gilt zwei Wochen, das sind 14 Tage. -/
theorem gast_dauer : gastDauerTage = 14 := rfl

end AustrianLawLean.TirJagdG.Jagdkarte
