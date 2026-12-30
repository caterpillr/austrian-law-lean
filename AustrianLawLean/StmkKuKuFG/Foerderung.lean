import AustrianLawLean.Grundlagen.SpaetestesEnde2020
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Kultur- und Kunstförderungsgesetz 2005 (KuKuFöG 2005): Entscheidungsfrist, Wertgrenzen und Gutachtenfrist

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, KuKuFöG 2005, Gesetzesnummer `20000802`, Abruf vom 30. Dezember 2026 (Gesamtfassung). § 5 (`LST40035735`, in dieser Fassung seit 2026-02-27), § 6 (`LST40020679`, seit 2017-01-01). Stichtage: § 5 Abs 7 gilt im Modell ab 2017-01-01 (`gilt_ab_frist`): die Fassung 2017 bis 2026 (`LST40020678`) hat Abs 7
wortgleich. § 6 gilt ab 2017-01-01 (`gilt_ab`). Davor sagt dieses Modul nichts (`nichtGeregelt`).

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

Zählweise (Annahme): Die Wochenfrist beginnt am Tag nach dem Einlangen und endet nach 98 Tagen (14 Wochen) bzw. 28 Tagen
(vier Wochen) am gleichen Wochentag. Ob ein Samstag, Sonntag oder Feiertag das Ende auf den nächsten Werktag verschiebt,
sagt der Text nicht; das Modell gibt den rechnerischen Tag. Fällt er auf einen freien Tag (`frei`), ist die Mitteilung bis zum nächsten
Werktag `offen` (Lesart wie § 33 Abs 2 AVG). Die vierwöchige Gutachtenfrist läuft im Modell ab der Übertragung; der Text nennt keinen
Beginn (Lesart).

Frühjahr 2020 (Annahme): Reicht die Frist in die Zeit vom 22. März bis 30. April 2020, ist eine Mitteilung nach dem rechnerischen Ende
`offen` bis zum spätestmöglichen Tag jeder Lesart (`Grundlagen.SpaetestesEnde2020`), danach `nein`. Ob die Fristenhemmung der COVID-19-Gesetze diese Entscheidungsfrist erfasst, ist nicht geprüft.

## Befunde

* Ein Antrag, der am 2. März 2026 vollständig einlangt und keinen Einreichtermin hat, muss bis zum 8. Juni 2026 mitgeteilt
  sein (Beispiel `beispielVollstaendig`); der 8. Juni 2026 ist ein Montag, am 9. Juni ist es zu spät. Endet die Frist an einem
  freien Tag, ist die Mitteilung bis zum nächsten Werktag offen (Beispiele zum 25. Dezember 2031).
* Ist ein Einreichtermin festgelegt, zählt die Frist von diesem Tag an, nicht vom Einlangen (Beispiel `beispielEinreichtermin`).
  Langt der vollständige Antrag erst nach dem Termin ein, ist der Beginn der Frist offen (Beispiel `beispielSpaet`).
* Der Text nennt keine Rechtsfolge für eine Mitteilung nach dem Fristende. `mitteilungInFrist` antwortet deshalb nur, ob
  die Mitteilung innerhalb der Frist liegt: `nein` heißt „nicht rechtzeitig“, nicht „unzulässig“ oder „gilt als genehmigt“.
* Bei Beträgen unter 1.000 Euro sagt § 6 nichts zur Information; das Ergebnis ist `nichtGeregelt`, nicht „keine Information“
  (kein Umkehrschluss). Die Befugnis, ein Gutachten abzugeben, bleibt unberührt.
* Bei genau 3.500 Euro gilt „ab 3.500 Euro“ (Abs 2): die Pflicht besteht. Das „kann“ in Abs 1 ist eine Befugnis und widerspricht
  ihr nicht (Beispiel `beispielGrenze`).

## Nicht modelliert

* § 5 Abs 1 bis 6 (Online-Antrag, Inhalt des Ansuchens, Höchstmaß der Förderung, Eigenleistung, Verwendungsnachweis, Bedingungen und
  Auflagen): Eingaben einer Einzelprüfung, keine Frist.
* § 6 Abs 4 (negatives Gutachten erst nach Gelegenheit zur Stellungnahme): eine Verfahrensvoraussetzung ohne Zahl oder Frist.
  Die Gegenseite (§ 6 Abs 2 Z 1 bis 3, Vorlage an die Landesregierung) ist Verfahrenspflicht des Kuratoriums.
* § 7 (Kunst im öffentlichen Raum, Konzept), § 9 bis § 12 (Zusammensetzung, Funktionsperiode drei Jahre nach § 9 Abs 3, Geschäftsordnung,
  Fachexpertinnen): Organisation.
* § 13 (Joanneumsfonds) und § 14 (Kulturbericht, bis Ende September des Folgejahres): Berichtspflichten des Landes ohne Rechtsfolge
  für Förderwerber.
* § 14a bis § 16a (Verweise, Inkrafttreten, Novellen): Inkrafttretensdaten sind außer den Stichtagen nicht gerechnet.

## Rechtsprechung

Keine Entscheidung zu § 5 Abs 7 oder § 6 gefunden (Abfragen im RIS am 30. Dezember 2026: VwGH nach dem Wort Kulturkuratorium, keine
Treffer; VwGH und VfGH nach dem Wort Kunstförderungsgesetz, die Treffer nach ihren Schlagworten nicht zum Gesetz gehörig und nicht im
Volltext gelesen).

## Geltungsbeginn

Stichtag oder Einlangen des Antrags vor 2017-01-01: `nichtGeregelt` (die Fassungen davor sind für die Fristfunktion nicht verglichen). Die Novelle LGBl. Nr. 19/2026
hat in § 5 nur Abs 5 Z 3 geändert, Abs 7 ist gleich geblieben.
-/

-- Modultabelle: § 5 Abs 7 (Entscheidungsfrist 14 Wochen), § 6 Abs 1 bis 3 (Wertgrenzen 1.000 und 3.500 Euro, Gutachtenfrist vier Wochen) | `beispielVollstaendig`, `beispielGrenze`

namespace AustrianLawLean.StmkKuKuFG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.SpaetestesEnde2020 (spaetestens)

/-- Erster Tag der geprüften Fassung von § 6 (Stichtag). -/
def gilt_ab : Datum := ⟨2017, 1, 1⟩

/-- Erster Tag, ab dem § 5 Abs 7 im geprüften Wortlaut gilt (LST40020678, wortgleich in LST40035735). -/
def gilt_ab_frist : Datum := ⟨2017, 1, 1⟩

/-- Antrag mit den Tatsachen, die § 5 Abs 7 liest. Pflichtfelder, keine Voreinstellungen. -/
structure Antrag where
  /-- Einlangen des vollständigen und mängelfreien Antrags (§ 5 Abs 7 Satz 2 mit Abs 2). -/
  vollstaendigAm : Datum
  /-- Festgelegter Einreichtermin (§ 5 Abs 7 Satz 3); `none`, wenn der Antrag an keinen Termin gebunden ist.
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
  /-- Stichtag oder Einlangen vor dem 1. Jänner 2017: nicht verglichen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 7: Die Entscheidung ist innerhalb von 14 Wochen mitzuteilen. Beginn: Einlangen des vollständigen Antrags, bei
    festgelegtem Einreichtermin dieser Tag (Abs 7 Satz 4). Dauer: 14 Wochen, also 98 Tage (Zählweise im Kopf).
    @key 20000802/p5/abs7/satz3
    @key 20000802/p5/abs7/satz4
    @nicht-modelliert 20000802/p5/abs7/satz1: Schriftform und Begründung der Ablehnung; Form.
    @nicht-modelliert 20000802/p5/abs7/satz2: Beilage der Begründung des Kulturkuratoriums; Form.
    @nicht-modelliert 20000802/p5/abs7/satz5: Anmerkungstext zu den Novellen, keine Regel. -/
def entscheidungsfrist (a : Antrag) (stichtag : Datum) : Entscheidungsfrist :=
  if Datum.lt stichtag gilt_ab_frist || Datum.lt a.vollstaendigAm gilt_ab_frist then .nichtGeregelt
  else match a.einreichtermin with
    | none => .endetAm (Datum.plusTage a.vollstaendigAm 98)
    | some t => if Datum.le a.vollstaendigAm t then .endetAm (Datum.plusTage t 98) else .offen

/-- Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag oder 24. Dezember (Lesart wie § 33 Abs 2 AVG). -/
def frei (d : Datum) : Bool :=
  decide (5 ≤ Datum.wochentag d) || ARG.Feiertage.istFeiertag d || Fristende.istKarfreitag d.toTag || Fristende.istHeiligerAbend d.toTag

/-- Der erste Tag ab `d`, der nicht frei ist (höchstens `n` Schritte). -/
def naechsterWerktag (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => if frei d then naechsterWerktag (Datum.plusTage d 1) n else d

/-- Reicht die Frist mit dem rechnerischen Ende `ende` (98 Tage) in die Zeit vom 22. März bis 30. April 2020? -/
def fruehjahr2020 (ende : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ (naechsterWerktag ende 8) && Datum.le ende (Datum.plusTage ⟨2020, 4, 30⟩ 98)

/-- Ob eine Mitteilung am Tag `mitteilung` innerhalb der Frist liegt. `nein` heißt nur „nicht rechtzeitig“: der Text nennt keine
    Rechtsfolge (kein „gilt als genehmigt“, kein Ausschluss). -/
def mitteilungInFrist (a : Antrag) (mitteilung stichtag : Datum) : Wertung.Wertung :=
  match entscheidungsfrist a stichtag with
  | .endetAm t =>
    if Datum.le mitteilung t then .ja
    else if fruehjahr2020 t then
      (if Datum.le mitteilung (spaetestens (a.einreichtermin.getD a.vollstaendigAm) (·.plusTage 98)) then .offen else .nein)
    else if Datum.le mitteilung (naechsterWerktag t 8) then .offen
    else .nein
  | .offen => .offen
  | .nichtGeregelt => .offen

/-- Lage nach § 6 Abs 1 bis 3 bei einem Förderansuchen mit dem Betrag in Cent (1 Euro = 100 Cent). -/
inductive Kuratoriumslage where
  /-- Unter 1.000 Euro: der Text sagt nichts. Kein Umkehrschluss zu „keine Information“. -/
  | nichtGeregelt
  /-- Von 1.000 Euro bis unter 3.500 Euro: Information (Abs 1); ein Gutachten kann abgegeben werden. -/
  | informiert
  /-- Ab 3.500 Euro: das Gutachten mit Entscheidungsempfehlung ist Pflicht (Abs 2), auch bei genau 3.500 Euro. -/
  | pflicht
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 2: Schwellen in Cent (100.000 Cent = 1.000 Euro; 350.000 Cent = 3.500 Euro).
    @key 20000802/p6/abs1
    @key 20000802/p6/abs2
    @nicht-modelliert 20000802/p6/abs4: Negatives Gutachten erst nach Gelegenheit zur Stellungnahme; Verfahrensregel ohne Zahl. -/
def kuratoriumslage (betragCent : Nat) (stichtag : Datum) : Kuratoriumslage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if betragCent < 100000 then .nichtGeregelt
  else if betragCent < 350000 then .informiert
  else .pflicht

/-- § 6 Abs 3 Satz 3: Die Fachexpertinnen und Fachexperten übermitteln ihr Gutachten spätestens binnen vier Wochen. Lesart: Die Frist
    läuft ab der Übertragung, deren Tag nicht mitzählt (der Text nennt keinen Beginn).
    @key 20000802/p6/abs3/satz3
    @nicht-modelliert 20000802/p6/abs3/satz2: Übertragung bei nicht mehrjährigen Ansuchen; Befugnis ohne Frist.
    @nicht-modelliert 20000802/p6/abs3/satz1: Vorbegutachtung mehrjähriger Ansuchen durch Übertragung an die Fachexpertinnen und Fachexperten; Verfahren ohne Frist. -/
def expertenFrist (uebertragenAm : Datum) : Datum := Datum.plusTage uebertragenAm 28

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
example : mitteilungInFrist ⟨⟨2031, 9, 1⟩, some ⟨2031, 9, 18⟩⟩ ⟨2031, 12, 29⟩ ⟨2031, 12, 30⟩ = .offen := by decide +kernel
example : mitteilungInFrist ⟨⟨2031, 9, 1⟩, some ⟨2031, 9, 18⟩⟩ ⟨2031, 12, 30⟩ ⟨2031, 12, 30⟩ = .nein := by decide +kernel
example : entscheidungsfrist ⟨⟨2016, 12, 31⟩, none⟩ ⟨2026, 12, 30⟩ = .nichtGeregelt := by decide +kernel
-- Frühjahr 2020: Einlangen 3. 2. 2020, rechnerisches Ende 11. 5. 2020. Ränder: Ende 20. 3. 2020 (nein), Einlangen 30. 4. (offen) und 1. 5. 2020 (nein).
example : mitteilungInFrist ⟨⟨2020, 2, 3⟩, none⟩ ⟨2020, 5, 11⟩ ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : mitteilungInFrist ⟨⟨2020, 2, 3⟩, none⟩ ⟨2020, 6, 15⟩ ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : mitteilungInFrist ⟨⟨2019, 12, 13⟩, none⟩ ⟨2020, 3, 23⟩ ⟨2026, 12, 30⟩ = .nein := by decide +kernel
-- Einlangen 30. 4. 2020: spätestmöglich 98 Tage ab dem 1. Mai, also 7. August.
example : mitteilungInFrist ⟨⟨2020, 4, 30⟩, none⟩ ⟨2020, 8, 7⟩ ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : mitteilungInFrist ⟨⟨2020, 4, 30⟩, none⟩ ⟨2020, 8, 10⟩ ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : mitteilungInFrist ⟨⟨2020, 5, 1⟩, none⟩ ⟨2020, 9, 1⟩ ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : mitteilungInFrist beispielVollstaendig ⟨2026, 6, 15⟩ ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : mitteilungInFrist beispielSpaet ⟨2026, 6, 9⟩ ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : entscheidungsfrist beispielVollstaendig ⟨2026, 12, 30⟩ = .endetAm ⟨2026, 6, 8⟩ := by decide +kernel

example : kuratoriumslage 99999 ⟨2026, 12, 30⟩ = .nichtGeregelt := by decide +kernel
example : kuratoriumslage 100000 ⟨2026, 12, 30⟩ = .informiert := by decide +kernel
example : kuratoriumslage 349999 ⟨2026, 12, 30⟩ = .informiert := by decide +kernel
example : kuratoriumslage beispielGrenze ⟨2026, 12, 30⟩ = .pflicht := by decide +kernel
example : kuratoriumslage 350001 ⟨2026, 12, 30⟩ = .pflicht := by decide +kernel

example : expertenFrist ⟨2026, 5, 4⟩ = ⟨2026, 6, 1⟩ := by decide +kernel

/-- § 6 Abs 2 für jeden Betrag: Ab dem Stichtag ist das Gutachten genau ab 3.500 Euro Pflicht. -/
theorem kuratoriumslage_pflicht_gdw (betragCent : Nat) (s : Datum) (hs : Datum.lt s gilt_ab = false) :
    kuratoriumslage betragCent s = .pflicht ↔ 350000 ≤ betragCent := by
  unfold kuratoriumslage
  rw [hs]
  by_cases h1 : betragCent < 100000
  · simp [h1]; omega
  · by_cases h2 : betragCent < 350000
    · simp [h1, h2]
    · simp [h1, h2]; omega

example : mitteilungInFrist ⟨⟨2016, 12, 31⟩, none⟩ ⟨2017, 1, 2⟩ ⟨2026, 12, 30⟩ = .offen := by decide +kernel

end AustrianLawLean.StmkKuKuFG
