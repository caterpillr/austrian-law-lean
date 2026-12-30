import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Kultur- und Kunstförderungsgesetz 2005 (KuKuFöG 2005): Entscheidungsfrist, Wertgrenzen und Gutachtenfrist

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, KuKuFöG 2005, Gesetzesnummer 20000802, Abruf vom 30. Dezember 2026 (Ganztext).
§ 5 (`LST40035735`, seit 2026-02-27), § 6 (`LST40020679`, seit 2017-01-01).

Frühere Fassungen: § 5 Abs 7 lautete von 1. Jänner 2017 bis 26. Februar
2026 wörtlich gleich (`LST40020678`, verglichen; 2026 änderte sich nur Abs 5 Z 3, der Landesrechnungshof wurde gestrichen). Beide
Funktionen gelten daher ab 2017-01-01 (`gilt_ab`); davor sagt das Modul nichts (`nichtGeregelt`). Frühere Fassungen (2013 bis 2016),
nur erwähnt und nicht angewandt: § 5 Abs 7 (`LST40011442`) nennt schon 14 Wochen, aber ohne den Satz zu Einreichterminen; § 6
(`LST40011443`) hat dieselben Beträge und vier Wochen.

Annahme: § 5 Abs 7 und § 6 betreffen nur die finanzielle Förderung (§ 4 Abs 2 Z 1), nicht Sachleistungen oder Räume. Alle
Funktionen setzen ein solches Ansuchen voraus.

Zitate (Wortlaut der Fassung oben):
* § 5 Abs 7 Satz 1: „Die Entscheidung der Landesregierung über die Förderung hat schriftlich zu erfolgen und ist im Falle der
  Ablehnung zu begründen.“ Satz 3: „Die Entscheidung ist der Förderungswerberin/dem Förderungswerber innerhalb von 14 Wochen ab
  Einlangen des vollständigen und mängelfreien Antrags (Abs. 2) mitzuteilen.“ Satz 4: „Für den Fall, dass Einreichtermine
  festgelegt werden, beginnt die Frist von 14 Wochen mit dem jeweiligen Einreichtermin, vorausgesetzt der Antrag ist vollständig
  und mängelfrei (Abs. 2).“
* § 6 Abs 1: „Das Kulturkuratorium (§ 9) ist über alle Ansuchen um finanzielle Förderung ab 1.000 Euro zu informieren. Es kann zu
  Ansuchen bis 3.500 Euro ein Gutachten abgeben; in diesem Fall sind die Abs. 2 bis 4 sinngemäß anzuwenden.“
* § 6 Abs 2: „Das Kulturkuratorium ist bei Ansuchen um finanzielle Förderung ab 3.500 Euro verpflichtet, 1. das gemäß § 5
  mängelfreie und vollständige Ansuchen inhaltlich zu prüfen, 2. ein Gutachten zu beschließen, das auch einen Vorschlag für die
  Mittelvergabe enthält (Entscheidungsempfehlung), und 3. das Ansuchen samt dem schriftlichen Gutachten an die Landesregierung
  weiterzuleiten.“
* § 6 Abs 3: „Diese haben ein Gutachten zu beschließen und spätestens binnen vier Wochen an das Kulturkuratorium zu übermitteln.“

Satzzählung: Die Sätze 3 und 4 des § 5 Abs 7 sind die Frist und der Einreichtermin.

Zählweise (Annahme): Die Wochenfrist beginnt am Tag nach dem Einlangen und endet nach 98 Tagen (14 Wochen) bzw. 28 Tagen
(vier Wochen) am gleichen Wochentag. Ob ein Samstag, Sonntag oder Feiertag das Ende auf den nächsten Werktag verschiebt,
sagt der Text nicht: Beide Lesarten werden gerechnet (`beideLesarten`, `Grundlagen.Fristende`); zwischen dem rechnerischen und
dem verschobenen Tag ist die Antwort offen.

## Geltungsbeginn

§ 5 Abs 7 und § 6 gelten in den hier verwendeten Fassungen seit 1. Jänner 2017 (`gilt_ab`); für einen früheren Stichtag gibt das
Modul `nichtGeregelt` (Beispiele). Das Gesetz selbst trat am 1. Dezember 2005 in Kraft; die Fassungen davor sind nicht modelliert.

## Befunde

* Ein Antrag, der am 2. März 2026 vollständig einlangt und keinen Einreichtermin hat, muss bis zum 8. Juni 2026 mitgeteilt
  sein (Beispiel `beispielVollstaendig`); der 8. Juni ist ein Montag, am 9. Juni ist es zu spät. Fällt das Ende auf einen
  Samstag, Sonntag oder Feiertag, ist die Antwort bis zum nächsten Werktag `offen`.
* Ist ein Einreichtermin festgelegt, zählt die Frist von diesem Tag an, nicht vom Einlangen (Beispiel `beispielEinreichtermin`).
  Langt der vollständige Antrag erst nach dem Termin ein, ist der Beginn der Frist offen (Beispiel `beispielSpaet`).
* Der Text nennt keine Rechtsfolge für eine Mitteilung nach dem Fristende. `mitteilungInFrist` antwortet deshalb nur, ob
  die Mitteilung innerhalb der Frist liegt: `nein` heißt „nicht rechtzeitig“, nicht „unzulässig“ oder „gilt als genehmigt“.
* Bei Beträgen unter 1.000 Euro sagt § 6 nichts zur Information, erlaubt aber ein Gutachten („bis 3.500 Euro“): Ergebnis
  `gutachtenMoeglich`, nicht „keine Information“ (kein Umkehrschluss).
* Bei genau 3.500 Euro gilt „ab 3.500 Euro“ (Abs 2): die Pflicht besteht. Das „kann“ in Abs 1 ist eine Befugnis und widerspricht
  ihr nicht (Beispiel `beispielGrenze`).

## Nicht modelliert

* § 3 Abs 8 und 9 (eine Abstimmung mit anderen Förderern darf nicht zur Voraussetzung gemacht werden; Vorhaben mit
  vorwiegend anderen Zwecken nicht vorwiegend aus Kulturmitteln): Regeln mit Rechtsfolge, nicht modelliert.
* § 5 Abs 1 bis 6 (Online-Antrag, Inhalt des Ansuchens, Höchstmaß der Förderung, Eigenleistung, Verwendungsnachweis, Bedingungen und
  Auflagen): Eingaben einer Einzelprüfung, keine Frist.
* § 6 Abs 4 (negatives Gutachten erst nach Gelegenheit zur Stellungnahme): eine Verfahrensvoraussetzung ohne Zahl oder Frist.
  Die Gegenseite (§ 6 Abs 2 Z 1 bis 3, Vorlage an die Landesregierung) ist Verfahrenspflicht des Kuratoriums.
* § 7 (Kunst im öffentlichen Raum, Konzept), § 9 bis § 12 (Zusammensetzung, Funktionsperiode drei Jahre nach § 9 Abs 3, Geschäftsordnung,
  Fachexpertinnen): Organisation.
* § 13 (Joanneumsfonds) und § 14 (Kulturbericht, bis Ende September des Folgejahres): Berichtspflichten des Landes ohne Rechtsfolge
  für Förderwerber.
* § 14a bis § 16a (Verweise, Inkrafttreten, Novellen): das Gesetz trat nach § 16 am 1. Dezember 2005 in Kraft; andere Daten sind nicht gerechnet.

## Rechtsprechung

Abgefragt am 30. Dezember 2026, Suchworte in Rechtssätzen und Entscheidungstexten: VwGH „Kulturkuratorium“ keine Treffer. VwGH
„Kunstförderungsgesetz“ 6 und VfGH „Kunstförderungsgesetz“ 3 Treffer, nicht gelesen; nach den Schlagworten andere Materien, bei
2006/08/0035 (‚Kunst Kultur‘) ungeklärt. Justiz wurde nicht abgefragt, ebenso wenig einzelne Paragraphen.
-/

-- Modultabelle: § 5 Abs 7 (Entscheidungsfrist 14 Wochen), § 6 Abs 1 bis 3 (Wertgrenzen 1.000 und 3.500 Euro, Gutachtenfrist vier Wochen) | `beispielVollstaendig`, `beispielGrenze`

namespace AustrianLawLean.StmkKuKuFG

open AustrianLawLean.Grundlagen

/-- Stichtag: erster Tag der verglichenen Fassungen von § 5 Abs 7 und § 6. -/
def gilt_ab : Datum := ⟨2017, 1, 1⟩

/-- Antrag mit den Tatsachen, die § 5 Abs 7 liest. Pflichtfelder, keine Voreinstellungen. -/
structure Antrag where
  /-- Einlangen des vollständigen und mängelfreien Antrags (§ 5 Abs 7 Satz 3 mit Abs 2). -/
  vollstaendigAm : Datum
  /-- Festgelegter Einreichtermin (§ 5 Abs 7 Satz 4); `none`, wenn der Antrag an keinen Termin gebunden ist.
      @nicht-modelliert 20000802/p5/abs1: Online-Antrag als Einreichform; keine Frist.
      @nicht-modelliert 20000802/p5/abs2: Inhalt des Ansuchens (Beschreibung, Finanzierungsplan); Eingabe der Einzelprüfung.
      @nicht-modelliert 20000802/p5/abs3: Höchstmaß und Eigenleistung; Maßstab ohne Frist.
      @nicht-modelliert 20000802/p5/abs4: Gewähr der fachlichen Voraussetzungen; Eingabe der Einzelprüfung.
      @nicht-modelliert 20000802/p5/abs5: Bindung an Widmung, Verwendungsnachweis, Kontrolle und Rückerstattung; Auflagen ohne Frist.
      @nicht-modelliert 20000802/p5/abs6: Bedingungen und Auflagen; Ermessen. -/
  einreichtermin : Option Datum

/-- Ergebnis der Entscheidungsfrist nach § 5 Abs 7. -/
inductive Entscheidungsfrist where
  /-- Die Mitteilung ist spätestens an diesem Tag fällig (rechnerisch, ohne Verschiebung). -/
  | endetAm (tag : Datum)
  /-- Der Einreichtermin liegt nach dem vollständigen Antrag: der Beginn der Frist ist offen. -/
  | offen
  /-- Vor dem Stichtag: nicht verglichen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 7: Die Entscheidung ist innerhalb von 14 Wochen mitzuteilen. Beginn: Einlangen des vollständigen Antrags, bei
    festgelegtem Einreichtermin dieser Tag (Abs 7 Satz 4). Dauer: 14 Wochen, also 98 Tage (Zählweise im Kopf). Nur finanzielle
    Förderung (§ 4 Abs 2 Z 1).
    @key 20000802/p5/abs7/satz3
    @key 20000802/p5/abs7/satz4
    @nicht-modelliert 20000802/p5/abs7/satz1-2: Schriftform und Begründung der Entscheidung; Form ohne Zahl.
    @nicht-modelliert 20000802/p5/abs7/satz5: Anmerkung zur Fassung. -/
def entscheidungsfrist (a : Antrag) (stichtag : Datum) : Entscheidungsfrist :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else match a.einreichtermin with
    | none => .endetAm (Datum.plusTage a.vollstaendigAm 98)
    | some t => if Datum.le a.vollstaendigAm t then .endetAm (Datum.plusTage t 98) else .offen

/-- Beide Lesarten zum Fristende, da der Text über freie Tage schweigt: der rechnerische Tag und der nach Art 5 EuFrÜb
    (`Grundlagen.Fristende`, Zivilrechtsregel) verschobene. Fallen sie zusammen, steht das Ende fest. -/
def beideLesarten (tag : Datum) : Fristende.Ende :=
  Fristende.Ende.aus tag.toTag (Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) tag.toTag).spaet

/-- Ob eine Mitteilung am Tag `mitteilung` innerhalb der Frist liegt. `nein` heißt nur „nicht rechtzeitig“: der Text nennt keine
    Rechtsfolge (kein „gilt als genehmigt“, kein Ausschluss). -/
def mitteilungInFrist (a : Antrag) (mitteilung stichtag : Datum) : Wertung.Wertung :=
  match entscheidungsfrist a stichtag with
  | .endetAm t => (beideLesarten t).rechtzeitig mitteilung.toTag
  | .offen => .offen
  | .nichtGeregelt => .offen

/-- Lage nach § 6 Abs 1 bis 3 bei einem Förderansuchen mit dem Betrag in Cent (1 Euro = 100 Cent). -/
inductive Kuratoriumslage where
  /-- Vor dem Stichtag. -/
  | nichtGeregelt
  /-- Unter 1.000 Euro: zur Information sagt der Text nichts; ein Gutachten kann abgegeben werden (Abs 1 Satz 2). -/
  | gutachtenMoeglich
  /-- Von 1.000 Euro bis unter 3.500 Euro: Information (Abs 1); ein Gutachten kann abgegeben werden. -/
  | informiert
  /-- Ab 3.500 Euro: das Gutachten mit Entscheidungsempfehlung ist Pflicht (Abs 2), auch bei genau 3.500 Euro. -/
  | pflicht
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 2: Schwellen in Cent (100.000 Cent = 1.000 Euro; 350.000 Cent = 3.500 Euro). Nur Ansuchen um finanzielle
    Förderung; die inhaltliche Prüfung nach Abs 2 Z 1 setzt zudem das vollständige und mängelfreie Ansuchen (§ 5) voraus.
    @key 20000802/p6/abs1
    @key 20000802/p6/abs2
    @nicht-modelliert 20000802/p6/abs4: Negatives Gutachten erst nach Gelegenheit zur Stellungnahme; Verfahrensregel ohne Zahl. -/
def kuratoriumslage (betragCent : Nat) (stichtag : Datum) : Kuratoriumslage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if betragCent < 100000 then .gutachtenMoeglich
  else if betragCent < 350000 then .informiert
  else .pflicht

/-- § 6 Abs 3 Satz 3: Die Fachexpertinnen und Fachexperten übermitteln ihr Gutachten spätestens binnen vier Wochen. Zählweise (Annahme):
    der Tag der Übertragung zählt nicht mit. Beide Lesarten zum freien Tag; `none` vor dem Stichtag.
    @key 20000802/p6/abs3/satz3
    @nicht-modelliert 20000802/p6/abs3/satz1-2: Übertragung der Vorbegutachtung an die Fachexpertinnen und Fachexperten; Verfahren ohne Frist. -/
def expertenFrist (uebertragenAm stichtag : Datum) : Option Fristende.Ende :=
  if Datum.lt stichtag gilt_ab then none else some (beideLesarten (Datum.plusTage uebertragenAm 28))

/-! ## Beispiele und Sätze -/

/-- Antrag vom 2. März 2026 ohne Einreichtermin. -/
def beispielVollstaendig : Antrag := { vollstaendigAm := ⟨2026, 3, 2⟩, einreichtermin := none }

/-- Einreichtermin 15. April 2026, vollständig am 1. April 2026 (der Beginn ist der Termin). -/
def beispielEinreichtermin : Antrag := { vollstaendigAm := ⟨2026, 4, 1⟩, einreichtermin := some ⟨2026, 4, 15⟩ }

/-- Einreichtermin 15. April 2026, vollständig erst am 20. April 2026. -/
def beispielSpaet : Antrag := { vollstaendigAm := ⟨2026, 4, 20⟩, einreichtermin := some ⟨2026, 4, 15⟩ }

/-- Grenzfall: Förderansuchen über genau 3.500 Euro (350.000 Cent). -/
def beispielGrenze : Nat := 350000

example : entscheidungsfrist beispielVollstaendig ⟨2026, 12, 30⟩ = .endetAm ⟨2026, 6, 8⟩ := by decide +kernel
example : entscheidungsfrist beispielEinreichtermin ⟨2026, 12, 30⟩ = .endetAm ⟨2026, 7, 22⟩ := by decide +kernel
example : entscheidungsfrist beispielSpaet ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : entscheidungsfrist beispielVollstaendig ⟨2016, 12, 31⟩ = .nichtGeregelt := by decide +kernel
example : mitteilungInFrist beispielVollstaendig ⟨2026, 6, 8⟩ ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : mitteilungInFrist beispielVollstaendig ⟨2026, 6, 9⟩ ⟨2026, 12, 30⟩ = .nein := by decide +kernel
-- Ende am Samstag, 13. Juni 2026
example : mitteilungInFrist { vollstaendigAm := ⟨2026, 3, 7⟩, einreichtermin := none } ⟨2026, 6, 15⟩ ⟨2026, 12, 30⟩ = .offen := by
  decide +kernel
example : mitteilungInFrist { vollstaendigAm := ⟨2026, 3, 7⟩, einreichtermin := none } ⟨2026, 6, 16⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel
example : mitteilungInFrist beispielVollstaendig ⟨2026, 6, 15⟩ ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : mitteilungInFrist beispielSpaet ⟨2026, 6, 9⟩ ⟨2026, 12, 30⟩ = .offen := by decide +kernel

example : kuratoriumslage 99999 ⟨2026, 12, 30⟩ = .gutachtenMoeglich := by decide +kernel
example : kuratoriumslage 100000 ⟨2026, 12, 30⟩ = .informiert := by decide +kernel
example : kuratoriumslage 349999 ⟨2026, 12, 30⟩ = .informiert := by decide +kernel
example : kuratoriumslage beispielGrenze ⟨2026, 12, 30⟩ = .pflicht := by decide +kernel
example : kuratoriumslage 350001 ⟨2026, 12, 30⟩ = .pflicht := by decide +kernel

example : expertenFrist ⟨2026, 5, 4⟩ ⟨2026, 12, 30⟩ = some (.am (Datum.toTag ⟨2026, 6, 1⟩)) := by decide +kernel

end AustrianLawLean.StmkKuKuFG
