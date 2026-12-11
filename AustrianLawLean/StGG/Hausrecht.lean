import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.PersFrBVG.Festnahme

/-!
# Hausrecht: Hausdurchsuchung nach Art 9 StGG und dem Hausrechtsgesetz 1862 (§§ 1 bis 6)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0.

Zitate (wörtlich, Gesetz zum Schutze des Hausrechtes, RGBl. Nr. 88/1862, Gesetzesnummer 10000005; im RIS als Verfassungsgesetz geführt, Vermerk „Gilt heute als Verfassungsgesetz (Art. 149 B-VG iVm Art. 9 StGG …)“):

* **Art 9 StGG** (`NOR12000065`): „Das Hausrecht ist unverletzlich. Das bestehende Gesetz vom 27. October 1862 (Reichs-Gesetz-Blatt Nr. 88) zum Schutze des Hausrechtes wird hiemit als Bestandtheil dieses Staatsgrundgesetzes erklärt.“
* **§ 1 HausrechtsG** (`NOR12000045`): „Eine Hausdurchsuchung, das ist die Durchsuchung der Wohnung oder sonstiger zum Hauswesen gehörigen Räumlichkeiten darf in der Regel nur kraft eines mit Gründen versehenen richterlichen Befehles unternommen werden. Dieser Befehl ist den Betheiligten sogleich oder doch innerhalb der nächsten 24 Stunden zuzustellen.“
* **§ 2 HausrechtsG** (`NOR12000046`): „Zum Zwecke der Strafgerichtspflege kann bei Gefahr am Verzuge auch ohne richterlichen Befehl eine Hausdurchsuchung von Gerichtsbeamten, Beamten der Sicherheitsbehörden oder Gemeindevorstehern angeordnet werden. Der zur Vornahme Abgeordnete ist mit einer schriftlichen Ermächtigung zu versehen, welche er dem Betheiligten vorzuweisen hat. Zu demselben Zwecke kann eine Hausdurchsuchung auch durch die Sicherheitsorgane aus eigener Macht vorgenommen werden, wenn gegen Jemanden ein Vorführungs- oder Verhaftbefehl erlassen, oder wenn Jemand auf der That betreten, durch öffentliche Nacheile oder öffentlichen Ruf einer strafbaren Handlung verdächtig bezeichnet oder im Besitze von Gegenständen betreten wird, welche auf die Betheiligung an einer solchen hinweisen. In beiden Fällen ist dem Betheiligten auf sein Verlangen sogleich oder doch binnen der nächsten 24 Stunden die Bescheinigung über die Vornahme der Hausdurchsuchung und deren Gründe zuzustellen.“
* **§ 3 HausrechtsG** (`NOR12000047`): „Zum Behufe der polizeilichen und finanziellen Aufsicht dürfen von den Organen derselben Hausdurchsuchungen nur in den durch das Gesetz bestimmten Fällen vorgenommen werden. Jedoch gelten auch hier die Vorschriften des vorhergehenden Paragraphes bezüglich der Ermächtigung zur Hausdurchsuchung und der Bescheinigung über deren Vornahme.“
* **§ 4 HausrechtsG** (`NOR12007813`): Strafe für Hausdurchsuchungen „gegen die vorstehenden Bestimmungen“ (Missbrauch der Amtsgewalt bei bösem Vorsatz, sonst Übertretung gegen die Pflichten eines öffentlichen Amtes; nicht modelliert).
* **§ 5 HausrechtsG** (`NOR12000049`): Die Hausdurchsuchungen sind „nach den Vorschriften der Strafproceßordnung vorzunehmen“ (zur Strafgerichtspflege und zur polizeilichen Aufsicht); die zur finanziellen Aufsicht nach dem Gefällsstrafgesetz. Die heutige StPO steht in `StPO.Durchsuchung`.
* **§ 6 HausrechtsG** (`NOR12000048`): „Bei jeder Hausdurchsuchung, bei welcher nichts Verdächtiges ermittelt wurde, ist dem Betheiligten auf sein Verlangen eine Bestätigung hierüber zu ertheilen.“ (Keine Frist; nicht modelliert.)

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS:

* **VfGH G72/2019 ua, 11. 12. 2019** (ECLI:AT:VFGH:2019:G72.2019; Rechtssatz JFR_20191211_19G00072_01, Volltext JFT_20191211_19G00072_00, Begründung Rn 2.7.6 bis 2.7.10; Aufhebung des § 135a StPO idF BGBl I 27/2018): Eine Durchsuchung verlangt die Besichtigung mit dem Ziel, bestimmte Sachen zu finden; (nur im Volltext, Rn 2.7.6, nicht im Rechtssatz:) „Bereits eine systematische Besichtigung wenigstens eines bestimmten Objektes genügt, um als Hausdurchsuchung gewertet zu werden“; „Ein bloßes Betreten einer Wohnung, etwa um zu sehen, von wem sie bewohnt wird, oder zur Feststellung der Räume nach Größe, Zahl und Beschaffenheit ist nicht als Hausdurchsuchung iSd Hausrechtsgesetzes 1862 zu beurteilen“. Die §§ 2 und 3 HausrechtsG „normieren“ „Ausnahmen von der Notwendigkeit des Vorliegens eines richterlichen Befehles“. Das Gesetz sehe vor, „dass der Betroffene sogleich oder doch binnen der nächsten 24 Stunden, sofern die Hausdurchsuchung nicht ohnehin in seiner Anwesenheit stattgefunden hat […], Kenntnis von der Hausdurchsuchung erlangt bzw erlangen kann“. Die Entscheidung nennt keinen Fristbeginn; „ab Kenntnis“ steht dort nicht. Das Modell liest die 24 Stunden ab der Maßnahme (Lesart, siehe `pruefeZustellung`).
* **VfGH B619/12 ua** (Rechtssatz JFR_09878799_12B00619_01): Hausdurchsuchung in Geschäftsräumen eines Unternehmens: § 12 WettbG lasse „verfassungskonform“ eine Hausdurchsuchung nur auf Grund eines richterlichen Befehls zu; „Eingriffe in das verfassungsgesetzlich geschützte Hausrecht unterliegen strengen Anforderungen“; der Umfang bestimme sich allein nach dem richterlichen Befehl. Der Rechtssatz sagt **nicht ausdrücklich**, dass Art 9 StGG Geschäftsräume schützt (siehe Spannungen).
* **VfGH B1031/11** und die weiteren Rechtssätze zu Art 9 sind nicht gelesen (nur die in `StGG.Geheimnis` zitierten).

## Modell

* **Anwendungsbereich (`Lage.schutzbereich`):** Eine Hausdurchsuchung liegt vor, wenn ein geschützter Raum (`Raumart`) systematisch besichtigt wird (Wertung `durchsuchung`, nach G72/2019); der Schutz von Wohnung und zum Hauswesen gehörigen Räumen folgt dem Wortlaut des § 1, **Geschäftsräume** sind eine offene Wertung (kein Satz in Wortlaut oder gelesener Rechtsprechung, siehe Spannungen).
* **Zulässigkeit (`pruefe`):** Ergebnis `mitBefehl` (begründeter richterlicher Befehl), `ohneBefehlZulaessig` auf einem von drei Wegen (`Weg`: Gefahr am Verzuge nach § 2 Satz 1, eigene Macht der Sicherheitsorgane nach § 2 Satz 3, Aufsicht nach § 3), `fehlt` (kein Befehl und keine Ausnahme), `offen`, `nichtGeregelt`. Die Anordnenden und die Gründe der eigenen Macht sind **geschlossene Listen** (`Anordnung`, `EigeneMachtGrund`).
* **Fristen (`pruefeZustellung`):** Zustellung des Befehls nach § 1 und Bescheinigung nach § 2 als `Stundenfrist ⟨24, true⟩` aus `PersFrBVG.Festnahme` („sogleich oder doch innerhalb der nächsten 24 Stunden“: genau 24 Stunden sind noch rechtzeitig, eine Minute später nicht; `zustellfrist_beidseitig`).
  **Lesart des Fristbeginns:** § 1 sagt nicht, ab wann die 24 Stunden laufen; das Modell nimmt den Beginn der Hausdurchsuchung (Lesart, kein Wortlaut).
* **Anschluss an Art 8 EMRK:** `hausrechtsgesetzGewahrt` liefert die Wertung, die in die gesetzliche Grundlage der Eingriffsschablone `EMRK.Eingriff.pruefe` einfließt (zusammen mit der StPO, siehe `StPO.Durchsuchung`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* `begruendet`, `gefahrAmVerzug`, `ermaechtigt`, `eigeneMachtGegeben`, `aufsichtGesetzlich` und `durchsuchung` sind `Wertung` mit der Voreinstellung `offen`; `Raumart.geschuetzt` entscheidet den Raum (Geschäftsräume und sonstige Räume: `offen`).
* **Offen ist nie zulässig:** `zulaessigFestgestellt` ist nur bei `mitBefehl` und `ohneBefehlZulaessig` wahr (`offen_nie_zulaessig`); ein feststehender Mangel (`fehlt`) schlägt das Offen anderer Wertungen (`ohne_ausnahme_fehlt`, Kleene-„oder“).

## Befunde

* **Die Gefahr am Verzug trägt nur bei der Strafgerichtspflege (`gefahr_nur_strafgerichtspflege`):** § 2 Satz 1 beginnt „Zum Zwecke der Strafgerichtspflege“; bei bloßer Aufsicht gilt § 3, der Ausnahmen nur „in den durch das Gesetz bestimmten Fällen“ kennt.
* **Der richterliche Befehl braucht Gründe (`unbegruendeter_befehl_traegt_nicht`):** Der Wortlaut des § 1 sagt „mit Gründen versehenen“; ein Befehl ohne Gründe trägt die Durchsuchung nicht, wenn keine Ausnahme vorliegt.
* **Die Fristen des Gesetzes haben zwei verschiedene Gegenstände:** In § 1 ist der Befehl zuzustellen (immer), in § 2 die Bescheinigung (nur „auf sein Verlangen“). Welche Rechtsfolge eine verspätete Zustellung hat, sagt das Gesetz nicht (siehe Nicht modelliert).

## Nicht modelliert

* Die Folge einer versäumten Zustellung oder Bescheinigung und die Strafe nach § 4; die Bestätigung nach § 6; die Vorschriften der StPO und des Gefällsstrafgesetzes im Einzelnen (§ 5; StPO siehe `StPO.Durchsuchung`).
* Das bloße Betreten einer Wohnung (keine Hausdurchsuchung nach G72/2019; es gilt Art 8 EMRK) und die Durchsuchung von Personen (kein Hausrecht).
* Die Frage, ob Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung nach der StPO ein „richterlicher Befehl“ im Sinn des § 1 ist (Lesart in `StPO.Durchsuchung`).

## Spannungen

### Hausrecht und Geschäftsräume: Wortlaut nennt Wohnung und zum Hauswesen gehörige Räumlichkeiten
**Art:** Ergänzung

**Wortlaut:** § 1 HausrechtsG nennt „der Wohnung oder sonstiger zum Hauswesen gehörigen Räumlichkeiten“; von Geschäftsräumen ist keine Rede.

**Rechtsprechung:** VfGH B619/12 ua: § 12 WettbG lässt verfassungskonform eine Hausdurchsuchung (der Geschäftsräume) nur auf Grund richterlichen Befehls zu; „Eingriffe in das verfassungsgesetzlich geschützte Hausrecht unterliegen strengen Anforderungen“. Dass Art 9 StGG Geschäftsräume schützt, sagt der gelesene Rechtssatz nicht ausdrücklich.

**Modell:** `Raumart.geschaeftsraum` ist `offen` (`geschaeftsraum_offen`). Das Modell überträgt das Hausrecht nicht auf Geschäftsräume und verneint es auch nicht; der Aufrufer setzt die Wertung ausdrücklich.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Hausrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt Stundenfrist)

/-- Die Art des durchsuchten Raums. Der Wortlaut des § 1 nennt die Wohnung und sonstige zum Hauswesen gehörige Räumlichkeiten. -/
inductive Raumart where
  /-- Die Wohnung. -/
  | wohnung
  /-- Sonstiger zum Hauswesen gehöriger Raum (Keller, Nebenraum): Zuordnung durch den Aufrufer nach dem Wortlaut. -/
  | zumHauswesenGehoerig
  /-- Geschäfts- oder Betriebsräume: kein Wortlaut, keine ausdrückliche Aussage der gelesenen Rechtssätze (siehe Spannungen). -/
  | geschaeftsraum
  /-- Anderer Ort (Fahrzeug, Grundstück): nicht entschieden. -/
  | sonstigerOrt
  deriving DecidableEq, Repr

/-- Fällt der Raum in den Schutz des § 1? Wohnung und zum Hauswesen gehörige Räume: `ja` (Wortlaut); Geschäftsräume und sonstige Orte: `offen`. -/
def Raumart.geschuetzt : Raumart → Wertung
  | .wohnung => .ja
  | .zumHauswesenGehoerig => .ja
  | .geschaeftsraum => .offen
  | .sonstigerOrt => .offen

/-- Der Zweck der Hausdurchsuchung nach der Einteilung der §§ 2 und 3. -/
inductive Zweck where
  /-- „Zum Zwecke der Strafgerichtspflege“ (§ 2). -/
  | strafgerichtspflege
  /-- „Zum Behufe der polizeilichen und finanziellen Aufsicht“ (§ 3). -/
  | aufsicht
  /-- Ein anderer Zweck: nur der richterliche Befehl des § 1 trägt ihn. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Gründe, aus denen die Sicherheitsorgane nach § 2 Satz 3 „aus eigener Macht“ durchsuchen dürfen (geschlossene Liste des Wortlauts). -/
inductive EigeneMachtGrund where
  /-- „gegen Jemanden ein Vorführungs- oder Verhaftbefehl erlassen“. -/
  | vorfuehrungsOderVerhaftbefehl
  /-- „auf der That betreten“. -/
  | aufDerThatBetreten
  /-- „durch öffentliche Nacheile oder öffentlichen Ruf einer strafbaren Handlung verdächtig bezeichnet“. -/
  | nacheileOderRuf
  /-- „im Besitze von Gegenständen betreten …, welche auf die Betheiligung an einer solchen hinweisen“. -/
  | besitzVerdaechtigerGegenstaende
  deriving DecidableEq, Repr

/-- Wer ordnet die Hausdurchsuchung an oder nimmt sie vor? Geschlossene Liste der §§ 1 und 2. -/
inductive Anordnung where
  /-- Weder Befehl noch Anordnung. -/
  | keine
  /-- Ein Richter (§ 1: „richterlicher Befehl“). -/
  | richter
  /-- „Gerichtsbeamte“ (§ 2 Satz 1, nur bei Gefahr am Verzuge). -/
  | gerichtsbeamter
  /-- „Beamten der Sicherheitsbehörden“ (§ 2 Satz 1, nur bei Gefahr am Verzuge). -/
  | sicherheitsbehoerde
  /-- „Gemeindevorsteher“ (§ 2 Satz 1, nur bei Gefahr am Verzuge). -/
  | gemeindevorsteher
  /-- „Sicherheitsorgane aus eigener Macht“ aus einem der Gründe des § 2 Satz 3. -/
  | sicherheitsorgan (grund : EigeneMachtGrund)
  /-- Eine andere Person (etwa ein Privater): kein Weg des Gesetzes. -/
  | andere
  deriving DecidableEq, Repr

/-- Zählt die Anordnung zu den Stellen, die nach § 2 Satz 1 bei Gefahr am Verzuge anordnen dürfen? -/
def Anordnung.gefahrAnordnender : Anordnung → Bool
  | .gerichtsbeamter => true
  | .sicherheitsbehoerde => true
  | .gemeindevorsteher => true
  | _ => false

/-- Die Lage einer Hausdurchsuchung. -/
structure Lage where
  /-- Der durchsuchte Raum. -/
  raum : Raumart
  /-- Der Zweck. -/
  zweck : Zweck
  /-- Wurde der Raum durchsucht, also mit dem Ziel besichtigt, bestimmte Sachen zu finden (nach VfGH G72/2019 auch durch systematische Besichtigung eines bestimmten Objekts)? `nein`: bloßes Betreten. -/
  durchsuchung : Wertung := .offen
  /-- Wer hat angeordnet? -/
  anordnung : Anordnung := .keine
  /-- § 1: Der richterliche Befehl ist „mit Gründen versehen“. -/
  begruendet : Wertung := .offen
  /-- § 2 Satz 1: Gefahr am Verzuge. -/
  gefahrAmVerzug : Wertung := .offen
  /-- § 2 Satz 2 (und § 3): Der zur Vornahme Abgeordnete hat eine schriftliche Ermächtigung. **Lesart:** eine Voraussetzung der Zulässigkeit, nicht nur eine Ordnungsvorschrift (§ 4 stellt die Vornahme „gegen die vorstehenden Bestimmungen“ unter Strafe). -/
  ermaechtigt : Wertung := .offen
  /-- § 2 Satz 3: Der genannte Grund (`Anordnung.sicherheitsorgan`) liegt tatsächlich vor. -/
  eigeneMachtGegeben : Wertung := .offen
  /-- § 3: Der Fall ist „durch das Gesetz bestimmt“. -/
  aufsichtGesetzlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- Der Weg einer Hausdurchsuchung ohne richterlichen Befehl. -/
inductive Weg where
  /-- § 2 Satz 1: Gefahr am Verzuge, angeordnet von einer der genannten Stellen, mit schriftlicher Ermächtigung. -/
  | gefahrAmVerzug
  /-- § 2 Satz 3: Sicherheitsorgane aus eigener Macht. -/
  | eigeneMacht
  /-- § 3: polizeiliche oder finanzielle Aufsicht in gesetzlich bestimmten Fällen, mit Ermächtigung. -/
  | aufsicht
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. `offen` ist weder zulässig noch unzulässig. -/
inductive Ergebnis where
  /-- Keine Hausdurchsuchung oder ein feststehend nicht geschützter Raum: § 1 regelt den Fall nicht (für das bloße Betreten gilt Art 8 EMRK). -/
  | nichtGeregelt
  /-- Ein begründeter richterlicher Befehl liegt vor. -/
  | mitBefehl
  /-- Ohne Befehl, aber auf einem Weg des Gesetzes. -/
  | ohneBefehlZulaessig (weg : Weg)
  /-- Weder ein tauglicher Befehl noch eine Ausnahme: Verstoß gegen § 1. -/
  | fehlt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung, ob ein tauglicher richterlicher Befehl vorliegt: ein Richter hat angeordnet und der Befehl ist begründet. Jede andere Anordnung ist feststehend kein Befehl. -/
def befehl (l : Lage) : Wertung :=
  match l.anordnung with
  | .richter => l.begruendet
  | _ => .nein

/-- § 2 Satz 1: Zur Strafgerichtspflege, bei Gefahr am Verzuge, angeordnet von Gerichtsbeamten, Beamten der Sicherheitsbehörden oder Gemeindevorstehern, mit schriftlicher Ermächtigung. -/
def wegGefahr (l : Lage) : Wertung :=
  if l.zweck = .strafgerichtspflege ∧ l.anordnung.gefahrAnordnender = true then
    Wertung.und l.gefahrAmVerzug l.ermaechtigt
  else .nein

/-- § 2 Satz 3: Zur Strafgerichtspflege durch Sicherheitsorgane aus eigener Macht, wenn der genannte Grund vorliegt. -/
def wegEigeneMacht (l : Lage) : Wertung :=
  match l.anordnung with
  | .sicherheitsorgan _ => if l.zweck = .strafgerichtspflege then l.eigeneMachtGegeben else .nein
  | _ => .nein

/-- § 3: Zur Aufsicht nur in den gesetzlich bestimmten Fällen, mit schriftlicher Ermächtigung (§ 3 Satz 2). -/
def wegAufsicht (l : Lage) : Wertung :=
  if l.zweck = .aufsicht then Wertung.und l.aufsichtGesetzlich l.ermaechtigt else .nein

/-- Die Wertung, ob eine Hausdurchsuchung im Schutz des § 1 vorliegt: Der Raum ist geschützt und es wurde durchsucht (Kleene-„und“). -/
def schutzbereich (l : Lage) : Wertung := Wertung.und l.raum.geschuetzt l.durchsuchung

/-- Die Prüfung nach den §§ 1 bis 3. Ist der Schutzbereich `nein`, ist der Fall nicht geregelt; ist er `offen`, ist das Ergebnis `offen`. Sonst gilt: Befehl oder Ausnahme (Kleene-„oder“). Bei `ja` ist es `mitBefehl`, wenn der Befehl trägt, sonst der erste tragende Weg; bei `nein` ist es `fehlt`, sonst `offen`. -/
def pruefe (l : Lage) : Ergebnis :=
  match schutzbereich l with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    match befehl l with
    | .ja => .mitBefehl
    | b =>
      match wegGefahr l, wegEigeneMacht l, wegAufsicht l with
      | .ja, _, _ => .ohneBefehlZulaessig .gefahrAmVerzug
      | _, .ja, _ => .ohneBefehlZulaessig .eigeneMacht
      | _, _, .ja => .ohneBefehlZulaessig .aufsicht
      | .nein, .nein, .nein => (match b with | .nein => .fehlt | _ => .offen)
      | _, _, _ => .offen

/-- Steht fest, dass die Hausdurchsuchung den §§ 1 bis 3 genügt? `false` heißt nur: nicht festgestellt (auch bei `offen`, `fehlt`, `nichtGeregelt`). -/
def Ergebnis.zulaessigFestgestellt : Ergebnis → Bool
  | .mitBefehl => true
  | .ohneBefehlZulaessig _ => true
  | _ => false

/-- Die Wertung des Hausrechtsgesetzes für die gesetzliche Grundlage nach Art 8 Abs 2 EMRK: `nein` bei `fehlt`; `ja` bei Befehl oder Ausnahme und bei einem nicht geregelten Fall (das Gesetz stellt dort keine Anforderung); `offen` bei `offen`.
    Das ist **nur die Seite des Hausrechtsgesetzes**: Die Grundlage verlangt zusätzlich die Voraussetzungen der StPO (`StPO.Durchsuchung`); beide sind mit `Wertung.und` zu verbinden. -/
def hausrechtsgesetzGewahrt : Ergebnis → Wertung
  | .fehlt => .nein
  | .offen => .offen
  | _ => .ja

/-! ## Fristen (§ 1 Satz 2, § 2 Satz 4) -/

/-- § 1 Satz 2 und § 2 Satz 4: „sogleich oder doch innerhalb der nächsten 24 Stunden“, „binnen der nächsten 24 Stunden“: 24 Stunden, die Grenze eingeschlossen (Lesart des Modells zu „innerhalb“ und „binnen“, wie bei `PersFrBVG.Festnahme.befehlZustellung`). -/
def zustellfrist : Stundenfrist := ⟨24, true⟩

/-- Ergebnis der Prüfung einer Zustellung. -/
inductive ZustellErgebnis where
  /-- Es gab nichts zuzustellen (die Bescheinigung wurde nicht verlangt). -/
  | nichtErforderlich
  /-- Innerhalb der 24 Stunden zugestellt. -/
  | rechtzeitig
  /-- Noch nicht zugestellt, die 24 Stunden laufen noch. -/
  | nochNichtFaellig
  /-- Nach den 24 Stunden zugestellt oder bis zum Stichtag nicht zugestellt. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- Prüft die Zustellung des Befehls (`pflicht := true`, § 1) oder der Bescheinigung (`pflicht := verlangt`, § 2): `beginn` ist der Beginn der Hausdurchsuchung (Lesart), `zugestellt` der Zeitpunkt der Zustellung (`none`: noch nicht), `stichtag` der Zeitpunkt der Beurteilung. -/
def pruefeZustellung (pflicht : Bool) (beginn : Zeitpunkt) (zugestellt : Option Zeitpunkt) (stichtag : Zeitpunkt) : ZustellErgebnis :=
  if pflicht = false then .nichtErforderlich
  else match zugestellt with
    | some z => if zustellfrist.haelt beginn z then .rechtzeitig else .versaeumt
    | none => if zustellfrist.haelt beginn stichtag then .nochNichtFaellig else .versaeumt

/-! ## Sätze -/

/-- **Satz (Offen ist nie zulässig; Setzung):** Ist das Ergebnis `offen`, steht die Zulässigkeit nicht fest. Das folgt aus der Definition von `zulaessigFestgestellt` und ist eine Setzung des Modells, kein Befund aus dem Gesetz. -/
theorem offen_nie_zulaessig (l : Lage) (h : pruefe l = .offen) : (pruefe l).zulaessigFestgestellt = false := by
  rw [h]; rfl

/-- **Satz (kein Befehl und keine Ausnahme ist ein Verstoß, auch wenn andere Wertungen offen sind):** Ist der Schutzbereich `ja` und kann weder ein Befehl noch einer der drei Wege vorliegen (anderer Zweck, keine Sicherheitsorgane, kein Richter), ist das Ergebnis `fehlt`, gleich wie `begruendet`, `gefahrAmVerzug`, `ermaechtigt` ausfallen. -/
theorem ohne_ausnahme_fehlt (l : Lage) (hs : schutzbereich l = .ja) (hz : l.zweck = .sonstiger)
    (ha : l.anordnung = .keine) : pruefe l = .fehlt := by
  simp [pruefe, hs, befehl, ha, wegGefahr, wegEigeneMacht, wegAufsicht, hz, Anordnung.gefahrAnordnender]

/-- **Satz (Gefahr am Verzuge trägt nur bei der Strafgerichtspflege):** Bei einem sonstigen Zweck (weder Strafgerichtspflege noch Aufsicht nach § 3) trägt die Gefahr am Verzuge die Anordnung durch Gerichtsbeamte nicht, auch wenn sie feststeht und die Ermächtigung vorliegt. -/
theorem gefahr_nur_strafgerichtspflege (l : Lage) (hs : schutzbereich l = .ja) (hz : l.zweck = .sonstiger)
    (ha : l.anordnung = .gerichtsbeamter) (_hg : l.gefahrAmVerzug = .ja) (_he : l.ermaechtigt = .ja) :
    pruefe l = .fehlt := by
  simp [pruefe, hs, befehl, ha, wegGefahr, wegEigeneMacht, wegAufsicht, hz, Anordnung.gefahrAnordnender]

/-- **Satz (begründeter Befehl):** Ein begründeter richterlicher Befehl trägt die Durchsuchung eines geschützten Raums. -/
theorem begruendeter_befehl_traegt (l : Lage) (hs : schutzbereich l = .ja) (ha : l.anordnung = .richter)
    (hb : l.begruendet = .ja) : pruefe l = .mitBefehl := by
  simp [pruefe, hs, befehl, ha, hb]

/-- **Satz (der Befehl braucht Gründe):** Ein richterlicher Befehl ohne Gründe (feststehend `nein`) trägt die Durchsuchung nicht; ohne Ausnahme ist sie ein Verstoß. -/
theorem unbegruendeter_befehl_traegt_nicht (l : Lage) (hs : schutzbereich l = .ja) (ha : l.anordnung = .richter)
    (hb : l.begruendet = .nein) (hz : l.zweck = .sonstiger) : pruefe l = .fehlt := by
  simp [pruefe, hs, befehl, ha, hb, wegGefahr, wegEigeneMacht, wegAufsicht, hz, Anordnung.gefahrAnordnender]

/-- **Satz (offener Schutzbereich bleibt offen):** Ist der Schutzbereich `offen` (etwa bei Geschäftsräumen), entscheidet das Modell nicht; es gibt weder `mitBefehl` noch `fehlt`. -/
theorem schutzbereich_offen_offen (l : Lage) (hs : schutzbereich l = .offen) : pruefe l = .offen := by
  simp [pruefe, hs]

/-- **Satz (Geschäftsräume sind offen):** Das Modell entscheidet den Schutz von Geschäftsräumen nicht. -/
theorem geschaeftsraum_offen : Raumart.geschuetzt .geschaeftsraum = .offen := rfl

/-- **Satz (bloßes Betreten ist keine Hausdurchsuchung):** Wird nicht durchsucht (`nein`), ist der Fall nach § 1 nicht geregelt, auch in der Wohnung. -/
theorem betreten_nicht_geregelt (l : Lage) (h : l.durchsuchung = .nein) : pruefe l = .nichtGeregelt := by
  simp [pruefe, schutzbereich, h, Wertung.und]
  cases l.raum.geschuetzt <;> rfl

/-- **Satz (Anschluss an Art 8 EMRK):** Ein Verstoß gegen das Hausrechtsgesetz (`fehlt`) ist die Wertung `nein` für die gesetzliche Grundlage; `offen` bleibt `offen`. -/
theorem fehlt_keine_grundlage : hausrechtsgesetzGewahrt .fehlt = .nein ∧ hausrechtsgesetzGewahrt .offen = .offen :=
  ⟨rfl, rfl⟩

/-- **Satz (Grenze beidseitig):** Genau 24 Stunden nach dem Beginn sind noch rechtzeitig, eine Minute später nicht. -/
theorem zustellfrist_beidseitig (b : Nat) :
    zustellfrist.haeltMin b (b + 1440) = true ∧ zustellfrist.haeltMin b (b + 1441) = false := by
  simp [Stundenfrist.haeltMin, zustellfrist]

/-! ## Beispiele -/

/-- Beispiel: eine Wohnung, im Rahmen der Strafgerichtspflege, mit begründetem richterlichem Befehl: `mitBefehl`. -/
example : pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .richter, begruendet := .ja } = .mitBefehl := by decide

/-- Beispiel: Gefahr am Verzuge, Sicherheitsbehörde, Ermächtigung: ohne Befehl zulässig auf dem Weg des § 2 Satz 1; ohne Ermächtigung (`nein`) steht die Unzulässigkeit fest; Ermächtigung offen: `offen`. -/
example :
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .sicherheitsbehoerde,
             gefahrAmVerzug := .ja, ermaechtigt := .ja } = .ohneBefehlZulaessig .gefahrAmVerzug ∧
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .sicherheitsbehoerde,
             gefahrAmVerzug := .ja, ermaechtigt := .nein } = .fehlt ∧
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .sicherheitsbehoerde,
             gefahrAmVerzug := .ja } = .offen := by decide

/-- Beispiel: Sicherheitsorgan aus eigener Macht (auf der That betreten): zulässig auf dem Weg der eigenen Macht, wenn der Grund vorliegt; liegt er feststehend nicht vor: `fehlt`. -/
example :
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .sicherheitsorgan .aufDerThatBetreten,
             eigeneMachtGegeben := .ja } = .ohneBefehlZulaessig .eigeneMacht ∧
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .sicherheitsorgan .aufDerThatBetreten,
             eigeneMachtGegeben := .nein } = .fehlt := by decide

/-- Beispiel: Aufsicht in einem gesetzlich bestimmten Fall mit Ermächtigung: zulässig auf dem Weg des § 3. -/
example :
    pruefe { raum := .wohnung, zweck := .aufsicht, durchsuchung := .ja, aufsichtGesetzlich := .ja, ermaechtigt := .ja } =
      .ohneBefehlZulaessig .aufsicht := by decide

/-- Beispiel: Richter, Gründe offen und keine Ausnahme: `offen`; ohne Anordnung zur Strafgerichtspflege: `fehlt`; anderer Zweck ohne Anordnung: `fehlt`. Bloßes Betreten: `nichtGeregelt`. Geschäftsraum: `offen`. -/
example :
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .richter } = .offen ∧
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja } = .fehlt ∧
    pruefe { raum := .wohnung, zweck := .sonstiger, durchsuchung := .ja } = .fehlt ∧
    pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .nein } = .nichtGeregelt ∧
    pruefe { raum := .geschaeftsraum, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .richter, begruendet := .ja } = .offen := by decide

/-- Beispiel (Grenzen beidseitig): Hausdurchsuchung am 11. Dezember 2026 um 10:00 Uhr; Zustellung am 12. Dezember um 10:00 Uhr (24:00 Stunden) ist rechtzeitig, um 10:01 Uhr (24:01) versäumt; noch nicht zugestellt am 12. Dezember um 10:00 Uhr: noch nicht fällig, um 10:01 Uhr: versäumt; Bescheinigung nicht verlangt: nicht erforderlich. -/
example :
    let b := Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0
    pruefeZustellung true b (some (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 0)) b = .rechtzeitig ∧
    pruefeZustellung true b (some (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 1)) b = .versaeumt ∧
    pruefeZustellung true b none (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 0) = .nochNichtFaellig ∧
    pruefeZustellung true b none (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 1) = .versaeumt ∧
    pruefeZustellung false b none (Zeitpunkt.um ⟨2026, 12, 20⟩ 10 1) = .nichtErforderlich := by decide

end AustrianLawLean.StGG.Hausrecht
