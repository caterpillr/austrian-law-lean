import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.NO.NotariatsaktMaengel
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notariatsakt per Video (§ 69b NO)

Kann man einen Notariatsakt per Video machen? Welche Identitätsprüfung, welche Verbindung, in welcher Reihenfolge wird unterschrieben?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 69b (`NOR40263748`); frühere Fassung `NOR40244397` (1. 7. 2022 bis 31. 12. 2024; Abs 1 bis 4a gleich lautend, Abs 5 kürzer).

Zitate:
* **§ 69b NO:**
  * § 69b Abs 1 Satz 1: „Ein Notariatsakt kann nach Maßgabe der verfügbaren technischen Voraussetzungen auch elektronisch unter Nutzung einer elektronischen Kommunikationsmöglichkeit errichtet werden.“
  * § 69b Abs 1 Satz 2: „Für die Errichtung gelten die Bestimmungen dieses Bundesgesetzes über die Aufnahme eines elektronisch errichteten Notariatsakts mit den sich aus Abs. 2 bis 4 ergebenden Abweichungen.“
  * § 69b Abs 2 Satz 1: „Der Notar hat bei einer nicht physisch anwesenden Partei durch Sicherungsmaßnahmen dafür zu sorgen, dass die Feststellung und Prüfung der Identität der Partei unter Verwendung eines elektronischen Verfahrens auf sichere und zweifelsfreie Weise erfolgen, dies“
  * § 69b Abs 2 Z 1: „anhand eines amtlichen Lichtbildausweises (§ 36b Abs. 2 dritter Satz) im Rahmen eines videogestützten elektronischen Verfahrens oder“
  * § 69b Abs 2 Z 2: „durch ein gesetzlich vorgesehenes Verfahren, mit dem gesichert dieselbe Information wie mit der Vorlage eines amtlichen Lichtbildausweises zur Verfügung gestellt wird (elektronischer Ausweis).“
  * § 69b Abs 2 Schlussteil Satz 1: „Der Bundesminister für Verfassung, Reformen, Deregulierung und Justiz hat mit Verordnung festzulegen, welche Maßnahmen zum Ausgleich des insofern potenziell bestehenden erhöhten Risikos der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) erforderlich sind, unter welchen Voraussetzungen sich der Notar für eine solche Identitätsfeststellung und -prüfung eines Dienstleisters bedienen kann und welche Anforderungen an die Datensicherheit, an die Fälschungssicherheit und an die Verlässlichkeit der Personen, die den Identifikationsvorgang konkret durchführen, erfüllt sein müssen.“
  * § 69b Abs 2 Schlussteil Satz 2: „Die näheren technischen Voraussetzungen für die Verfahren nach Z 1 und 2 sind in Richtlinien der Österreichischen Notariatskammer zu regeln.“
  * § 69b Abs 2 Schlussteil Satz 3: „Die endgültige Verantwortung für die Erfüllung der Pflicht zur Identifizierung verbleibt beim Notar.“
  * § 69b Abs 2 Schlussteil Satz 4: „Sämtliche der bei der Feststellung und Prüfung der Identität der Partei unter Verwendung eines elektronischen Verfahrens erhobenen Daten und aufgezeichneten Vorgänge müssen dem Notar zur Sicherstellung der Erfüllung der ihn treffenden Sorgfaltspflichten unmittelbar zur Verfügung stehen.“
  * § 69b Abs 2 Schlussteil Satz 5: „Ist dem Notar anhand dessen eine abschließende Erfüllung der ihn treffenden Identifizierungs- und sonstigen Sorgfaltspflichten nicht möglich, so hat die Aufnahme des Notariatsakts unter Nutzung einer elektronischen Kommunikationsmöglichkeit zu unterbleiben.“
  * § 69b Abs 3 Satz 1: „Bei der Aufnahme des Notariatsakts müssen alle Parteien ununterbrochen entweder physisch vor dem Notar anwesend oder mit dem Notar und den anderen Parteien unter Nutzung einer elektronischen Kommunikationsmöglichkeit durch eine optische und akustische Zweiweg-Verbindung in Echtzeit verbunden sein.“
  * § 69b Abs 3 Satz 2: „Wird die Verbindung vorübergehend unterbrochen, so hat der Notar mit der Errichtung des Notariatsakts innezuhalten und erst dann fortzufahren, wenn die Verbindung wieder vollständig hergestellt ist.“
  * § 69b Abs 4 Satz 1: „§ 68 gilt mit der Maßgabe, dass die unter Nutzung einer elektronischen Kommunikationsmöglichkeit verbundene Partei ihre elektronische Signatur (Art. 3 Z 10 eIDAS-VO) dem Notariatsakt zeitlich vor einer allenfalls physisch vor dem Notar anwesenden Partei beizufügen hat.“
  * § 69b Abs 4 Satz 2: „Zusätzlich zu den Angaben nach § 68 Abs. 2 hat der Notar im Notariatsakt auch anzuführen, dass der Notariatsakt unter Nutzung einer elektronischen Kommunikationsmöglichkeit durch eine optische und akustische Zweiweg-Verbindung zustande gekommen ist und welche Partei sich derart an der Aufnahme des Notariatsakts beteiligt hat; für den Fall des Fehlens dieser Angabe gilt § 68 Abs. 2 letzter Satz sinngemäß.“
  * § 69b Abs 4a Satz 1: „Die Errichtung eines Notariatsakts unter Nutzung einer elektronischen Kommunikationsmöglichkeit kann auch dadurch erfolgen, dass die physisch vor dem Notar anwesenden Parteien die zu errichtende Urkunde wahlweise händisch unterschreiben oder elektronisch signieren und die mit dem Notar elektronisch verbundenen Parteien die zu errichtende Urkunde elektronisch signieren.“
  * § 69b Abs 4a Satz 2: „Wird von einer oder mehreren der physisch vor dem Notar anwesenden Parteien von der Möglichkeit der händischen Unterschrift Gebrauch gemacht, so sind zunächst sämtliche elektronischen Signaturen auf dem elektronisch errichteten Dokument anzubringen.“
  * § 69b Abs 4a Satz 3: „In der Folge ist vom Notar ein Ausdruck dieses Dokuments herzustellen, auf dem sodann die händischen Unterschriften anzubringen sind.“
  * § 69b Abs 4a Satz 4: „Im Anschluss daran hat der Notar den Ausdruck am Schluss mit einem Hinweis auf seine Eigenschaft als öffentlicher Notar händisch zu unterschreiben und sein Amtssiegel beizufügen.“
  * § 69b Abs 4a Satz 5: „Den auf diese Weise errichteten Notariatsakt hat der Notar in der Folge gemäß § 110 Abs. 3 im Urkundenarchiv des österreichischen Notariats nach § 140e zu speichern.“
  * § 69b Abs 4a Satz 6: „Ein Notariatsakt unter Nutzung einer elektronischen Kommunikationsmöglichkeit kann darüber hinaus auch dadurch errichtet werden, dass zunächst das Papierdokument von den physisch vor dem Notar anwesenden Parteien händisch unterschrieben wird, sofern diese nicht elektronisch signieren wollen.“
  * § 69b Abs 4a Satz 7: „In der Folge hat der Notar dieses Dokument den übrigen Parteien elektronisch bereitzustellen.“
  * § 69b Abs 4a Satz 8: „Nach der Anbringung der elektronischen Signaturen durch alle weiteren Parteien hat der Notar das elektronische Dokument mit seiner elektronischen Beurkundungssignatur zu versehen und den auf diese Weise errichteten Notariatsakt gemäß § 110 Abs. 3 im Urkundenarchiv (§ 140e) zu speichern.“
  * § 69b Abs 5: „Soweit personenbezogene Daten nach dieser Bestimmung verarbeitet werden, geschieht dies in Erfüllung einer öffentlichen Aufgabe nach § 1, aufgrund der Verpflichtung des Notars zur Identifikation der Parteien sowie zum Zweck der Verhinderung oder Bekämpfung der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) oder der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung nach den Bestimmungen dieses Bundesgesetzes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚NO §69b‘ (0 Treffer). Nicht abgefragt: VwGH, VfGH, BVwG zu § 69b.

## Spannungen

**Wortlautfragen:**
* § 69b Abs 4 Satz 1 verlangt, dass die verbundene Partei ihre elektronische Signatur vor der anwesenden beifügt; Abs 4a Satz 6 bis 8 erlaubt, dass zuerst die anwesenden Parteien das Papierdokument händisch unterschreiben und die übrigen Parteien danach elektronisch signieren. Abs 4a ist ein zweiter Weg (‚kann auch dadurch erfolgen‘).
* § 69b Abs 1: ‚nach Maßgabe der verfügbaren technischen Voraussetzungen‘; was verfügbar ist, ist Eingabe.
* Abs 2 verweist für das videogestützte Verfahren auf eine Verordnung des Justizministers und auf Richtlinien der Notariatskammer. Die Richtlinien sind hier nicht gelesen.
* Die Verordnung ist die Notar-E-Identifikations-Verordnung (NEIV, BGBl. II Nr. 1/2019 in der Fassung BGBl. II Nr. 185/2020, Gesetzesnummer 20010541, gelesen in der Fassung vom 24. Dezember 2026). Sie verlangt geschulte Mitarbeiter und einen abgetrennten Raum mit Zugangskontrolle (§ 2),
  Tonaufzeichnung, Bildschirmkopien von Gesicht und beiden Seiten des Ausweises, Kopfbewegung, Nennung der Seriennummer, Prüfung der Sicherheitsmerkmale und die Eingabe einer zugesandten Ziffernfolge (§ 3). Das Eingabefeld `identitaetSicher` meint diese Anforderungen mit.
* § 4 Abs 1 NEIV bricht die Online-Identifikation ab, wenn die Sichtprüfung nicht möglich ist oder ‚sonstige Unstimmigkeiten oder Unsicherheiten vorliegen‘; dann ist `identitaetSicher` `nein` und der Akt nach § 69b Abs 2 nicht per Video aufzunehmen. Ausnahme ist § 4 Abs 2
  (Geldwäscheverdacht): Die Identifikation wird zu Ende geführt, damit die Partei nichts merkt; ob dann aufgenommen werden darf, richtet sich nach § 69b Abs 2 Schlussteil Satz 5 (`sorgfaltErfuellbar`).

## Befunde

* **Ja, ein Notariatsakt per Video ist möglich**, außer bei letztwilligen Anordnungen und bei der Beurkundung der Bekanntmachung (`no_video_ausschluss`); dazu Identitätsprüfung und ununterbrochene Verbindung (`no_video_beispiele`).
* **Alle unterschreiben elektronisch,** auch Zeugen; nur eine vor dem Notar anwesende Partei darf im Fall des § 69b Abs 4a mit der Hand unterschreiben (`no_video_signaturen`).
* **Unterbrechung:** Der Notar hält inne, bis die Verbindung wieder vollständig steht (`no_unterbrechung`).
* **Die fehlende Angabe über die Video-Teilnahme** nimmt dem Akt nicht die Kraft einer öffentlichen Urkunde (`no_video_angabe_fehlt_kein_verlust`).

## Annahmen

* Ob die Technik verfügbar ist, die Identität sicher und zweifelsfrei geprüft ist und die Sorgfaltspflichten erfüllbar sind, ist Eingabe. Die Funktionen gelten ab 1. Juli 2022; davor `none`.

## Nicht modelliert

* @nicht-modelliert p69b/abs1/satz2: Verweis auf die Regeln über den elektronisch errichteten Akt mit den Abweichungen aus Abs 2 bis 4, die hier gerechnet sind.
* @nicht-modelliert p69b/abs2/s1/satz1: Verordnungsermächtigung.
* @nicht-modelliert p69b/abs2/s1/satz2: Richtlinienermächtigung.
* @nicht-modelliert p69b/abs2/s1/satz3: Die Verantwortung bleibt beim Notar; keine Voraussetzung.
* @nicht-modelliert p69b/abs2/s1/satz4: Datenverfügbarkeit beim Notar; organisatorische Pflicht.
* @nicht-modelliert p69b/abs4a/satz7: Das elektronische Bereitstellen des Dokuments ist ein Arbeitsschritt ohne eigene Rechtsfolge.
* @nicht-modelliert p69b/abs4a/satz5: Speicherung im Urkundenarchiv; Ablauf, keine Voraussetzung.
* @nicht-modelliert p69b/abs5: Datenschutz-Rechtsgrundlage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 69b NO (Notariatsakt per Video: Identitätsprüfung, Verbindung, Unterbrechung, Reihenfolge der Signaturen) | `no_video_beispiele`, `no_video_ausschluss`, `no_signaturwege`, `no_video_signaturen`, `no_unterbrechung`

namespace AustrianLawLean.NO.NotariatsaktOnline

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-- Wofür der Akt dienen soll. -/
inductive Gegenstand69b where
  | rechtsgeschaeft
  /-- Erbvertrag oder andere letztwillige Anordnung (§ 67 Abs 1 Satz 2, § 70 Satz 2). -/
  | letztwilligeAnordnung
  /-- Beurkundung der Bekanntmachung von Erklärungen oder der Zustellung von Urkunden (§ 83 Abs 1 Satz 2). -/
  | bekanntmachung
  deriving DecidableEq, Repr

/-- Wie die Identität der nicht anwesenden Partei geprüft wird. -/
inductive Identitaetsweg69b where
  /-- Amtlicher Lichtbildausweis im Rahmen eines videogestützten elektronischen Verfahrens. -/
  | videoMitLichtbildausweis
  | elektronischerAusweis
  /-- Ein anderes Verfahren. -/
  | anderer
  deriving DecidableEq, Repr

/-- Wer beim Videoakt unterschreibt. -/
inductive Rolle69b where
  /-- Partei, die physisch vor dem Notar ist. -/
  | anwesendePartei
  /-- Partei, die elektronisch verbunden ist. -/
  | verbundenePartei
  /-- Zeuge, Dolmetsch, Vertrauensperson. -/
  | andere
  deriving DecidableEq, Repr

structure Unterzeichner69b where
  rolle : Rolle69b
  zeichnung : AustrianLawLean.NO.NotariatsaktMaengel.Zeichnung
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 lit g Satz 3 und 4 mit § 69b Abs 4a Satz 1:** Alle unterschreiben elektronisch; die anwesende Partei darf wahlweise händisch unterschreiben. -/
def signaturenGehoerig69b (stichtag : Datum) (u : List Unterzeichner69b) : Bool :=
  u.all (fun x => AustrianLawLean.NO.NotariatsaktMaengel.zeichnungGehoerig68 stichtag true (x.rolle == .anwesendePartei) x.zeichnung == some true)

/-- Die Voraussetzungen der Videoerrichtung. -/
structure Video69b where
  /-- Verfügbare technische Voraussetzungen. -/
  technikVerfuegbar : Bool
  identitaet : Identitaetsweg69b
  /-- Feststellung und Prüfung sicher und zweifelsfrei. -/
  identitaetSicher : Wertung
  /-- Anhand der Daten sind die Identifizierungs- und Sorgfaltspflichten abschließend erfüllbar. -/
  sorgfaltErfuellbar : Wertung
  /-- Alle Parteien ununterbrochen anwesend oder in Echtzeit optisch und akustisch in beide Richtungen verbunden. -/
  verbindungUnunterbrochen : Bool
  /-- Wer unterschreibt und wie. -/
  unterzeichner : List Unterzeichner69b
  deriving DecidableEq, Repr

/-- **§ 69b Abs 2 Schlussteil Satz 5:** Ist die Errichtung mangels abschließender Sorgfaltspflichten zu unterlassen?
    * @key p69b/abs2/s1/satz5 -/
def unterbleibt69b (stichtag : Datum) (sorgfaltErfuellbar : Wertung) : Option Wertung :=
  abFassung ⟨2022, 7, 1⟩ stichtag (Wertung.nicht sorgfaltErfuellbar)

/-- **§ 69b Abs 1 bis 4a:** Darf der Akt elektronisch unter Nutzung einer elektronischen Kommunikationsmöglichkeit errichtet werden? Nicht für letztwillige Anordnungen und die Bekanntmachung; sonst nur, wenn die Technik verfügbar, die Identität der nicht anwesenden Partei
    nach Z 1 oder Z 2 sicher geprüft, die Sorgfaltspflichten erfüllbar, die Verbindung ununterbrochen ist und alle so unterschreiben, wie § 68 Abs 1 lit g und § 69b Abs 4a es zulassen.
    * @key p69b/abs1/satz1
    * @key p69b/abs2/satz1
    * @key p69b/abs2/z1
    * @key p69b/abs2/z2
    * @key p69b/abs3/satz1 -/
def videoNotariatsakt69b (stichtag : Datum) (g : Gegenstand69b) (v : Video69b) : Option Ausgang :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (if g != .rechtsgeschaeft then .ausgeschlossen
     else if !v.technikVerfuegbar || v.identitaet == .anderer || !v.verbindungUnunterbrochen || !signaturenGehoerig69b stichtag v.unterzeichner then .ausgeschlossen
     else match Wertung.und v.identitaetSicher v.sorgfaltErfuellbar with
       | .ja => .besteht
       | .nein => .ausgeschlossen
       | .offen => .offen)

/-- Was der Notar bei einer Unterbrechung tun muss. -/
inductive Unterbrechung69b where
  | innehalten
  | fortfahren
  deriving DecidableEq, Repr

/-- **§ 69b Abs 3 Satz 2:** Bei vorübergehender Unterbrechung innehalten und erst bei vollständig wiederhergestellter Verbindung fortfahren.
    * @key p69b/abs3/satz2 -/
def unterbrechung69b (stichtag : Datum) (verbindungWiederVollstaendig : Bool) : Option Unterbrechung69b :=
  abFassung ⟨2022, 7, 1⟩ stichtag (if verbindungWiederVollstaendig then .fortfahren else .innehalten)

/-! ## Unterschriften (Abs 4 und 4a) -/

/-- Der Weg der Errichtung. -/
inductive Weg69b where
  /-- Abs 4: alle signieren elektronisch. -/
  | nurElektronisch
  /-- Abs 4a Satz 1 bis 4: zuerst alle elektronischen Signaturen, dann Ausdruck mit händischen Unterschriften. -/
  | elektronischDannAusdruck
  /-- Abs 4a Satz 6 bis 8: zuerst die Papierurkunde händisch, dann die übrigen elektronisch. -/
  | papierDannElektronisch
  deriving DecidableEq, Repr

/-- Wann die Parteien signiert haben (nur die Reihenfolge). -/
structure Reihenfolge69b where
  /-- Die verbundene Partei hat vor der physisch anwesenden signiert. -/
  verbundeneZuerst : Bool
  /-- Die händischen Unterschriften stehen auf einem Ausdruck nach allen elektronischen Signaturen. -/
  handAufAusdruckNachElektronisch : Bool
  /-- Die händischen Unterschriften stehen auf dem Papier, bevor die übrigen elektronisch signieren. -/
  handVorElektronisch : Bool
  /-- Wie die anwesende Partei unterschreibt. -/
  anwesende : AustrianLawLean.NO.NotariatsaktMaengel.Zeichnung
  deriving DecidableEq, Repr

/-- Ob die anwesende Partei mit der Hand zeichnet (alles außer der elektronischen Signatur). -/
def haendisch69b (z : AustrianLawLean.NO.NotariatsaktMaengel.Zeichnung) : Bool := z != .elektronischeSignatur

/-- **§ 69b Abs 4 Satz 1 und Abs 4a:** Ist die Reihenfolge der Unterschriften auf diesem Weg eingehalten? Abs 4: verbundene Partei vor der anwesenden. Abs 4a: anwesende Parteien wahlweise händisch; dann erst alle elektronischen, dann der Ausdruck mit den händischen; oder zuerst das Papier, sofern sie nicht elektronisch signieren wollen.
    * @key p69b/abs4/satz1
    * @key p69b/abs4a/satz1
    * @key p69b/abs4a/satz2
    * @key p69b/abs4a/satz3
    * @key p69b/abs4a/satz6 -/
def reihenfolgeEingehalten69b (stichtag : Datum) (w : Weg69b) (r : Reihenfolge69b) : Option Bool :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (match w with
     | .nurElektronisch => !haendisch69b r.anwesende && r.verbundeneZuerst
     | .elektronischDannAusdruck => if haendisch69b r.anwesende then r.handAufAusdruckNachElektronisch else r.verbundeneZuerst
     | .papierDannElektronisch => haendisch69b r.anwesende && r.handVorElektronisch)

/-- Der Abschluss durch den Notar je nach Weg. -/
inductive NotarAbschluss69b where
  /-- Abs 4a Satz 4: Ausdruck händisch mit Hinweis auf die Eigenschaft als Notar unterschreiben und Siegel beifügen. -/
  | ausdruckUnterschreibenUndSiegeln
  /-- Abs 4a Satz 8: elektronisches Dokument mit der Beurkundungssignatur versehen. -/
  | beurkundungssignatur
  deriving DecidableEq, Repr

/-- **§ 69b Abs 4a Satz 4 und 8:** Was der Notar zum Abschluss tut. Ausdruck mit händischen Unterschriften: selbst händisch unterschreiben und siegeln; sonst die Beurkundungssignatur (für den rein elektronischen Weg § 68 Abs 1 lit h).
    * @key p69b/abs4a/satz4
    * @key p69b/abs4a/satz8 -/
def notarAbschluss69b (stichtag : Datum) (w : Weg69b) (anwesende : AustrianLawLean.NO.NotariatsaktMaengel.Zeichnung) : Option NotarAbschluss69b :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (match w with
     | .elektronischDannAusdruck => if haendisch69b anwesende then .ausdruckUnterschreibenUndSiegeln else .beurkundungssignatur
     | .nurElektronisch | .papierDannElektronisch => .beurkundungssignatur)

/-- Ob die zusätzlichen Angaben vollständig sind und was ihr Fehlen für die Urkunde bedeutet. -/
structure Videoangaben69b where
  vollstaendig : Bool
  urkundenkraft : AustrianLawLean.NO.NotariatsaktMaengel.Urkundenkraft
  deriving DecidableEq, Repr

/-- **§ 69b Abs 4 Satz 2:** Der Akt enthält zusätzlich die Angaben zum Zustandekommen und zur Partei. Fehlen sie, gilt § 68 Abs 2 letzter Satz sinngemäß: Das nimmt dem Akt nicht die Kraft einer öffentlichen Urkunde (`urkundenkraft66` mit dem Verstoß gegen Abs 2).
    * @key p69b/abs4/satz2 -/
def videoAngaben69b (stichtag : Datum) (zustandekommenAngefuehrt parteiAngefuehrt : Bool) : Option Videoangaben69b :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (let vollstaendig := zustandekommenAngefuehrt && parteiAngefuehrt
     ⟨vollstaendig, (AustrianLawLean.NO.NotariatsaktMaengel.urkundenkraft66 stichtag ⟨.nein, .nein, !vollstaendig⟩).getD .offen⟩)

/-! ## Beispiele -/

def musterVideo : Video69b :=
  ⟨true, .videoMitLichtbildausweis, .ja, .ja, true, [⟨.verbundenePartei, .elektronischeSignatur⟩]⟩

theorem no_video_signaturen :
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with unterzeichner := [⟨.verbundenePartei, .elektronischeSignatur⟩, ⟨.anwesendePartei, .unterschrift⟩] } = some .besteht ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with unterzeichner := [⟨.verbundenePartei, .unterschrift⟩] } = some .ausgeschlossen ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with unterzeichner := [⟨.verbundenePartei, .elektronischeSignatur⟩, ⟨.andere, .unterschrift⟩] } = some .ausgeschlossen ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with unterzeichner := [⟨.anwesendePartei, .handzeichen false⟩] } = some .ausgeschlossen := by decide

theorem no_video_beispiele :
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft musterVideo = some .besteht ∧ videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with identitaet := .elektronischerAusweis } = some .besteht ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with technikVerfuegbar := false } = some .ausgeschlossen ∧ videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with identitaet := .anderer } = some .ausgeschlossen ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with verbindungUnunterbrochen := false } = some .ausgeschlossen ∧ videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with identitaetSicher := .nein } = some .ausgeschlossen ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with sorgfaltErfuellbar := .nein } = some .ausgeschlossen ∧ videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with identitaetSicher := .offen } = some .offen ∧
    videoNotariatsakt69b ⟨2022, 6, 30⟩ .rechtsgeschaeft musterVideo = none ∧ videoNotariatsakt69b ⟨2022, 7, 1⟩ .rechtsgeschaeft musterVideo = some .besteht ∧
    unterbleibt69b ⟨2026, 12, 24⟩ .nein = some .ja ∧ unterbleibt69b ⟨2026, 12, 24⟩ .ja = some .nein ∧ unterbleibt69b ⟨2026, 12, 24⟩ .offen = some .offen ∧ unterbleibt69b ⟨2022, 6, 30⟩ .nein = none := by decide

theorem no_video_ausschluss :
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .letztwilligeAnordnung musterVideo = some .ausgeschlossen ∧ videoNotariatsakt69b ⟨2026, 12, 24⟩ .bekanntmachung musterVideo = some .ausgeschlossen := by decide

theorem no_unterbrechung :
    unterbrechung69b ⟨2026, 12, 24⟩ false = some .innehalten ∧ unterbrechung69b ⟨2026, 12, 24⟩ true = some .fortfahren ∧ unterbrechung69b ⟨2022, 6, 30⟩ true = none := by decide

theorem no_video_angabe_fehlt_kein_verlust :
    videoAngaben69b ⟨2026, 12, 24⟩ false true = some ⟨false, .dadurchNichtBeruehrt⟩ ∧ videoAngaben69b ⟨2026, 12, 24⟩ true false = some ⟨false, .dadurchNichtBeruehrt⟩ ∧
    videoAngaben69b ⟨2026, 12, 24⟩ false false = some ⟨false, .dadurchNichtBeruehrt⟩ ∧ (videoAngaben69b ⟨2026, 12, 24⟩ true true).map (·.vollstaendig) = some true ∧
    videoAngaben69b ⟨2022, 6, 30⟩ true true = none := by decide

theorem no_signaturwege :
    reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .nurElektronisch ⟨true, false, false, .elektronischeSignatur⟩ = some true ∧ reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .nurElektronisch ⟨false, false, false, .elektronischeSignatur⟩ = some false ∧
    reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .nurElektronisch ⟨true, false, false, .unterschrift⟩ = some false ∧ reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .elektronischDannAusdruck ⟨false, true, false, .unterschrift⟩ = some true ∧
    reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .elektronischDannAusdruck ⟨false, false, false, .unterschrift⟩ = some false ∧ reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .elektronischDannAusdruck ⟨false, false, false, .elektronischeSignatur⟩ = some false ∧
    reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .elektronischDannAusdruck ⟨true, false, false, .elektronischeSignatur⟩ = some true ∧
    reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .papierDannElektronisch ⟨false, false, true, .unterschrift⟩ = some true ∧ reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .papierDannElektronisch ⟨false, false, false, .unterschrift⟩ = some false ∧
    reihenfolgeEingehalten69b ⟨2026, 12, 24⟩ .papierDannElektronisch ⟨false, false, true, .elektronischeSignatur⟩ = some false ∧ reihenfolgeEingehalten69b ⟨2022, 6, 30⟩ .nurElektronisch ⟨true, false, false, .elektronischeSignatur⟩ = none ∧
    notarAbschluss69b ⟨2026, 12, 24⟩ .nurElektronisch .elektronischeSignatur = some .beurkundungssignatur ∧ notarAbschluss69b ⟨2026, 12, 24⟩ .elektronischDannAusdruck .unterschrift = some .ausdruckUnterschreibenUndSiegeln ∧
    notarAbschluss69b ⟨2026, 12, 24⟩ .elektronischDannAusdruck .elektronischeSignatur = some .beurkundungssignatur ∧ notarAbschluss69b ⟨2026, 12, 24⟩ .papierDannElektronisch .unterschrift = some .beurkundungssignatur ∧
    notarAbschluss69b ⟨2022, 6, 30⟩ .nurElektronisch .elektronischeSignatur = none := by decide

/-! Am ersten Tag der jeweiligen Fassung wird schon geantwortet. -/

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn1_NotariatsaktOnline :
    unterbleibt69b ⟨2022, 7, 1⟩ .nein = some .ja ∧
    unterbrechung69b ⟨2022, 7, 1⟩ false = some .innehalten ∧
    reihenfolgeEingehalten69b ⟨2022, 7, 1⟩ .nurElektronisch ⟨true, false, false, .elektronischeSignatur⟩ = some true ∧
    notarAbschluss69b ⟨2022, 7, 1⟩ .nurElektronisch .elektronischeSignatur = some .beurkundungssignatur := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn2_NotariatsaktOnline :
    videoAngaben69b ⟨2022, 7, 1⟩ false true = some ⟨false, .dadurchNichtBeruehrt⟩ := by decide

end AustrianLawLean.NO.NotariatsaktOnline
