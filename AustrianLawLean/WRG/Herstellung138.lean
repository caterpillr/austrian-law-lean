import AustrianLawLean.WRG.Verunreinigung31

/-!
# Ohne Bewilligung gebaut oder abgelagert: Was darf die Wasserrechtsbehörde verlangen? (§ 138 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 138 (`NOR12143823`). Diese Fassung gilt laut RIS seit 1. Jänner 2000. Für frühere Tage gibt das Modell keine Antwort.

Zitate:
* **§ 138 WRG:**
  * § 138 Abs 1 Satz 1: „Unabhängig von Bestrafung und Schadenersatzpflicht ist derjenige, der die Bestimmungen dieses Bundesgesetzes übertreten hat, wenn das öffentliche Interesse es erfordert oder der Betroffene es verlangt, von der Wasserrechtsbehörde zu verhalten, auf seine Kosten“
  * § 138 Abs 1 lit a: „eigenmächtig vorgenommene Neuerungen zu beseitigen oder die unterlassenen Arbeiten nachzuholen,“
  * § 138 Abs 1 lit b: „Ablagerungen oder Bodenverunreinigungen durch geeignete Maßnahmen zu sichern, wenn die Beseitigung gemäß lit. a nicht oder im Vergleich zur Sicherung an Ort und Stelle nur mit unverhältnismäßigen Schwierigkeiten (Aufwand) möglich ist,“
  * § 138 Abs 1 lit c: „die durch eine Gewässerverunreinigung verursachten Mißstände zu beheben,“
  * § 138 Abs 1 lit d: „für die sofortige Wiederherstellung beschädigter gewässerkundlicher Einrichtungen zu sorgen.“
  * § 138 Abs 2: „In allen anderen Fällen einer eigenmächtig vorgenommenen Neuerung oder unterlassenen Arbeit hat die Wasserrechtsbehörde eine angemessene Frist zu bestimmen, innerhalb deren entweder um die erforderliche wasserrechtliche Bewilligung nachträglich anzusuchen, die Neuerung zu beseitigen oder die unterlassene Arbeit nachzuholen ist.“
  * § 138 Abs 3: „Bei drohender Gefahr für das Leben oder die Gesundheit von Menschen oder für die Umwelt hat die Wasserrechtsbehörde zur Wahrung des öffentlichen Interesses in den Fällen des Abs. 1 die zur Beseitigung der Gefährdung notwendigen Maßnahmen unmittelbar anzuordnen und gegen Ersatz der Kosten durch den Verpflichteten nötigenfalls unverzüglich durchführen zu lassen.“
  * § 138 Abs 4 Satz 1: „Wenn das öffentliche Interesse die Beseitigung eigenmächtig vorgenommener Neuerungen, das Nachholen unterlassener Arbeiten oder die Sicherung von Ablagerungen oder Bodenverunreinigungen verlangt und der nach Abs. 1 Verpflichtete nicht dazu verhalten oder zum Kostenersatz herangezogen werden kann, dann kann an seiner Stelle dem Liegenschaftseigentümer der Auftrag erteilt oder der Kostenersatz auferlegt werden, wenn er die eigenmächtige Neuerung, das Unterlassen der Arbeit oder die Bodenverunreinigung ausdrücklich gestattet hat oder wenn er der Ablagerung zugestimmt oder sie freiwillig geduldet und ihm zumutbare Abwehrmaßnahmen unterlassen hat.“
  * § 138 Abs 4 Satz 2: „Dies gilt bei Ablagerungen auch für Rechtsnachfolger des Liegenschaftseigentümers, wenn sie von der Ablagerung Kenntnis hatten oder bei gehöriger Aufmerksamkeit Kenntnis haben mußten.“
  * § 138 Abs 4 Satz 3: „§ 31 Abs. 6 findet in allen Fällen dieses Absatzes sinngemäß Anwendung.“
  * § 138 Abs 4 Satz 4: „§ 16 Abs. 4 Forstgesetz 1975 bleibt unberührt.“
  * § 138 Abs 5 Satz 1: „Maßnahmen, die Gegenstand einer behördlichen Anordnung oder eines behördlichen Auftrages gemäß Abs. 1 lit. b sind, bedürfen keiner wasserrechtlichen Bewilligung oder einer Bewilligung nach anderen Vorschriften.“
  * § 138 Abs 5 Satz 2: „Soweit durch solche Maßnahmen Rechte Dritter berührt werden, findet § 72 Anwendung.“
  * § 138 Abs 6: „Als Betroffene im Sinne des Abs. 1 sind die Inhaber bestehender Rechte (§ 12 Abs. 2), die Fischereiberechtigten sowie die Einforstungsberechtigten anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „WRG 1959 §138“ und Absätze davon mit Suchworten zu Verjährung, Duldung, Alternativauftrag, öffentlichem Interesse und Abs 4; OGH, Norm „WRG §138“. Nur Rechtssätze, nicht alle Treffer. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH 99/07/0136 (9. 3. 2000; ECLI:AT:VWGH:2000:1999070136.X02):** »da es eine "Verjährung" bezüglich konsensloser Zustände nicht gibt« Deshalb fragt keine Funktion hier nach dem Alter des Zustandes.
* **VwGH Ra 2026/07/0073 (8. 9. 2026; ECLI:AT:VWGH:2026:RA2026070073.L02):** »Die Einreichung eines (unzulässigen) Bewilligungsantrages kann nicht ausreichend sein, um einen Alternativauftrag nach § 138 Abs. 2 WRG 1959 zu erfüllen.« Deckt `alternativauftragErfuellt`.
* **VwGH Ro 2014/07/0086 (23. 10. 2014; ECLI:AT:VWGH:2014:RO2014070086.J01):** »Ein Alternativauftrag nach § 138 Abs. 2 WRG 1959 setzt weder ein Erfordernis im öffentlichen Interesse noch ein Verlangen eines Betroffenen voraus.« Deckt die Reihenfolge in `auftrag`.
* **VwGH 2009/07/0141 (20. 9. 2012; ECLI:AT:VWGH:2012:2009070141.X07):** »Das auf öffentliche Interessen gründende Erfordernis nach § 138 Abs 1 lit a WRG, den gesetzmäßigen Zustand herzustellen, schließt einen Alternativauftrag gemäß § 138 Abs 2 WRG aus.«
* **VwGH 91/07/0087 (12. 10. 1993; ECLI:AT:VWGH:1993:1991070087.X05):** »Insoweit verdrängt die spezielle Norm des letzten Halbsatzes des ersten Satzes des § 121 Abs 1 WRG die Anwendbarkeit des § 138 Abs 1 lit a WRG« Bei Abweichungen von einer bewilligten Anlage entscheidet die Überprüfung; `auftrag` gibt dafür `nachParagraph121`.
* **VwGH 2000/07/0023 (23. 1. 2002; ECLI:AT:VWGH:2002:2000070023.X02):** »Die bloße Zustimmung zur Ablagerung kann für die Liegenschaftseigentümer gemäß § 138 Abs. 4 erster Satz WRG 1959 idF 1990/252 nur dann haftungsbegründend wirken, wenn der Verursacher (§ 138 Abs. 1 legcit) zur Beseitigung der eigenmächtigen Neuerungen gemäß § 138 Abs. 1 WRG 1959 nicht verhalten werden könnte.« Die Zustimmung allein genügt also, aber nur ersatzweise (`voraussetzung`).
* **VwGH 2000/07/0064 (21. 3. 2002; ECLI:AT:VWGH:2002:2000070064.X06):** »unterlässt er es zumutbare Abwehrmaßnahmen zu setzen« Zur Duldung.
* **VwGH 2006/07/0038 (13. 12. 2007; ECLI:AT:VWGH:2007:2006070038.X05):** »Ist er derjenige, der die eigenmächtige Neuerung selbst vorgenommen hat, dann findet auf ihn § 138 Abs. 1 (oder 2) legcit Anwendung, und zwar ohne die Einschränkungen des Abs. 4.« Wer selbst gebaut hat, ist der Verpflichtete nach Abs 1 oder 2 und nicht nur ersatzweise.
* **VwGH 2007/07/0108 (30. 9. 2010; ECLI:AT:VWGH:2010:2007070108.X02):** »Eine Heranziehung des Liegenschaftseigentümers aus seiner subsidiären Haftung nach § 138 Abs 4 WRG kommt nur bei Vorliegen öffentlicher Interessen in Betracht« Das Verlangen eines Betroffenen genügt für Abs 4 nicht.
* **OGH, RS0046111 (ECLI:AT:OGH0002:1973:RS0046111):** »Die allfällige Möglichkeit der Herbeiführung einer Entscheidung der Wasserrechtsbehörde nach § 138 WRG schließt die gerichtliche Geltendmachung von Unterlassungsansprüchen, die sich auf das bürgerliche Recht stützen, nicht aus.« Die Gerichte stehen daneben offen; nicht gerechnet.
* **OGH, RS0046092 (ECLI:AT:OGH0002:1971:RS0046092):** »Es ist möglich, daß der gleiche Rechtsstreit Gegenstand eines wasserrechtlichen und eines gerichtlichen Verfahrens wird« Ebenso.
* **OGH, RS0057231 (ECLI:AT:OGH0002:1995:RS0057231):** »Die Antragstellung eines Betroffenen gemäß § 138 Abs 1 WRG bei der Verwaltungsbehörde unterbricht in sinngemäßer Anwendung des § 1497 ABGB gleich einer Klage die Verjährung des geltend gemachten Rechtes.« Betrifft die zivilrechtliche Verjährung; nicht gerechnet.
* **OGH, RS0082388 (ECLI:AT:OGH0002:1995:RS0082388):** »muß sich der Liegenschaftseigentümer jene Neuerungen eines früheren Eigentümers zurechnen lassen, die er aufrecht erhält, also wissentlich bestehen läßt« Siehe Spannungen.
* **VwGH 2004/07/0065 (16. 12. 2004; ECLI:AT:VWGH:2004:2004070065.X06):** »dass der Grundeigentümer nicht (allein) wegen der in dieser Bestimmung genannten Verhaltensweisen (auch) als primär Verantwortlicher herangezogen werden kann« Siehe Spannungen.

## Annahmen

* Ob das öffentliche Interesse eine Herstellung erfordert, ob eine Beseitigung unverhältnismäßig schwierig ist, ob eine Bewilligung von vornherein ausgeschlossen ist, ob eine Gefahr droht und ob jemand noch herangezogen werden kann, sind Wertungen.
* Eine Bewilligung ist ‚von vornherein ausgeschlossen‘ nach einer Grobprüfung; das ist Rechtsprechung, nicht Wortlaut (VwGH 2009/07/0178, Ra 2019/07/0044).
* Die Kenntnis der Rechtsnachfolger und die Voraussetzungen beim Vorgänger sind Wertungen; ob der Vorgänger die Voraussetzungen erfüllt haben muss, ist nicht geklärt.

## Befunde

* **Befund in Alltagssprache (`wrg_auftrag138_stufen`):** Verlangt das öffentliche Interesse die Beseitigung oder verlangt sie ein Betroffener, bekommen Sie keine Wahl; sonst setzt die Behörde eine Frist, in der Sie nachträglich ansuchen oder beseitigen.
* **Befund in Alltagssprache (`wrg_eigentuemer138_faelle`):** Als Liegenschaftseigentümer haften Sie für fremde Ablagerungen nur ersatzweise und nur unter engen Voraussetzungen.

## Spannungen

### Ob die Aufrechterhaltung eines fremden Zustandes den Eigentümer primär verantwortlich macht
**Art:** Höchstgericht

**Stellen:** § 138 Abs 1 und 4 WRG, OGH RS0082388, VwGH 2004/07/0065

**Wortlaut:** § 138 Abs 1 Satz 1 nennt „derjenige, der die Bestimmungen dieses Bundesgesetzes übertreten hat“; Abs 4 Satz 1 lässt den Auftrag an den Liegenschaftseigentümer nur ersatzweise zu (`NOR12143823`).

**Rechtsprechung:** OGH RS0082388 (1995): »muß sich der Liegenschaftseigentümer jene Neuerungen eines früheren Eigentümers zurechnen lassen, die er aufrecht erhält«. VwGH 2004/07/0065: die Novelle 1990 erlaubt die primäre Heranziehung nicht allein wegen der in Abs 4 genannten Verhaltensweisen.

**Modell:** `WRG.Herstellung138.eigentuemerHaftung138` rechnet nach dem VwGH die Haftung des Eigentümers nur ersatzweise; dass er als Verursacher primär haftet, ist Sache des Sachverhalts.

### § 138 Abs 4: Genügt die Zustimmung allein?
**Art:** Wortlaut

**Stellen:** § 138 Abs 4 Satz 1 WRG, § 31 Abs 4 WRG

**Wortlaut:** „wenn er der Ablagerung zugestimmt oder sie freiwillig geduldet und ihm zumutbare Abwehrmaßnahmen unterlassen hat“ (`NOR12143823`).

**Rechtsprechung:** VwGH 2000/07/0023: die bloße Zustimmung kann die Haftung begründen, wenn der Verursacher nicht herangezogen werden kann.

**Modell:** `WRG.Herstellung138.voraussetzung` folgt dem VwGH (Zustimmung, oder Duldung samt Unterlassen). `WRG.Verunreinigung31.voraussetzungAbs4` lässt für den gleich gebauten Satz in § 31 Abs 4 die Zustimmung ohne Unterlassen offen.

## Nicht modelliert

Die angemessene Frist des Abs 2 bestimmt die Behörde; wann eine Frist gewahrt ist, ist Eingabe. Abs 5 Satz 2 verweist auf § 72 (Betreten fremder Grundstücke), nicht gerechnet. Die Kostenersatzpflicht nach Abs 3 und das Forstgesetz sind nur genannt.

@nicht-modelliert p138/abs4/satz4: § 16 Abs 4 Forstgesetz 1975 bleibt unberührt
@nicht-modelliert p138/abs5/satz2: Verweis auf § 72 für Rechte Dritter, § 72 ist nicht Teil dieses Pakets

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 138 WRG, VwGH Ra 2026/07/0073, 2000/07/0023, OGH RS0082388 | `wrg_auftrag138_stufen`, `wrg_alternativ138_erfuellt`, `wrg_eigentuemer138_faelle`

namespace AustrianLawLean.WRG.Herstellung138

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Verunreinigung31 (Person Haftung haftungAus altfallStichtag)

/-- Die heutige Fassung gilt seit 1. Jänner 2000. -/
def stand : Datum := ⟨2000, 1, 1⟩

/-- Die Art der Übertretung: nach ihr richten sich die Maßnahmen des Abs 1 und die Haftung des Eigentümers nach Abs 4. -/
inductive Uebertretung where
  /-- Eigenmächtig vorgenommene Neuerung. -/
  | neuerung
  /-- Unterlassene Arbeit. -/
  | unterlasseneArbeit
  | ablagerung
  | bodenverunreinigung
  /-- Missstände durch eine Gewässerverunreinigung. -/
  | missstaende
  /-- Beschädigte gewässerkundliche Einrichtung. -/
  | messeinrichtung
  deriving DecidableEq, Repr

/-- § 138 Abs 6: Betroffene sind Inhaber bestehender Rechte, Fischereiberechtigte und Einforstungsberechtigte; die Aufzählung ist abschließend.
    @key p138/abs6 -/
def betroffen (bestehendesRecht fischereiberechtigt einforstungsberechtigt : Wertung) : Wertung :=
  bestehendesRecht.oder (fischereiberechtigt.oder einforstungsberechtigt)

/-- Was die Behörde aufzutragen hat. -/
inductive Auftrag where
  | keiner
  /-- Herstellung nach Abs 1, ohne Wahl. -/
  | nachAbs1
  /-- Alternativauftrag nach Abs 2: ansuchen, beseitigen oder nachholen. -/
  | alternativ
  /-- Kein Alternativauftrag, weil eine Bewilligung von vornherein ausscheidet; was stattdessen folgt, regelt Abs 2 nicht. -/
  | keinAlternativauftrag
  /-- Abweichung von einer bewilligten Anlage: Überprüfung nach § 121. -/
  | nachParagraph121
  /-- Abs 1 verlangt nichts und Abs 2 nennt nur Neuerungen und unterlassene Arbeiten. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 138 Abs 1 und 2: `verlangt`: jemand verlangt die Herstellung; `betroffene`: diese Person ist Betroffene nach Abs 6 (`betroffen`).
    `abweichung`: die Neuerung ist eine Abweichung von einer bewilligten, noch nicht überprüften Anlage.
    @key p138/abs1/satz1
    @key p138/abs2 -/
def auftrag (tag : Datum) (uebertreten : Wertung) (art : Uebertretung) (oeffentlichesInteresse verlangt betroffene abweichung ausgeschlossen : Wertung) : Option Auftrag :=
  if Datum.lt tag stand then none
  else some (
    let abs1 := oeffentlichesInteresse.oder (verlangt.und betroffene)
    let weiter : Auftrag := match abs1 with
      | .ja => .nachAbs1
      | .offen => .offen
      | .nein => match art with
        | .neuerung | .unterlasseneArbeit => (match ausgeschlossen with
          | .ja => .keinAlternativauftrag
          | .nein => .alternativ
          | .offen => .offen)
        | _ => .nichtGeregelt
    match uebertreten with
    | .nein => .keiner
    | .offen => .offen
    | .ja => match art with
      | .neuerung => (match abweichung with
        | .ja => .nachParagraph121
        | .offen => .offen
        | .nein => weiter)
      | _ => weiter)

/-- Die Maßnahme eines Auftrags nach Abs 1. -/
inductive Massnahme where
  | beseitigenOderNachholen
  | sichern
  | missstaendeBeheben
  | wiederherstellen
  | offen
  deriving DecidableEq, Repr

/-- § 138 Abs 1 lit a bis d: Bei Ablagerungen und Bodenverunreinigungen tritt die Sicherung an die Stelle der Beseitigung, wenn diese unmöglich oder unverhältnismäßig schwierig ist.
    @key p138/abs1/lita
    @key p138/abs1/litb
    @key p138/abs1/litc
    @key p138/abs1/litd -/
def massnahme (art : Uebertretung) (unmoeglich unverhaeltnismaessig : Wertung) : Massnahme :=
  match art with
  | .neuerung | .unterlasseneArbeit => .beseitigenOderNachholen
  | .ablagerung | .bodenverunreinigung => (match unmoeglich.oder unverhaeltnismaessig with
    | .ja => .sichern
    | .nein => .beseitigenOderNachholen
    | .offen => .offen)
  | .missstaende => .missstaendeBeheben
  | .messeinrichtung => .wiederherstellen

/-- Was auf einen Alternativauftrag hin geschehen ist. -/
inductive Reaktion where
  /-- Beseitigt oder die Arbeit nachgeholt. -/
  | hergestellt
  /-- Ein zulässiger Antrag auf nachträgliche Bewilligung. -/
  | zulaessigerAntrag
  | unzulaessigerAntrag
  | nichts
  deriving DecidableEq, Repr

/-- § 138 Abs 2: Ist der Alternativauftrag erfüllt? Ein unzulässiger Antrag genügt nicht (VwGH Ra 2026/07/0073); `fristgerecht`: binnen der bestimmten Frist. -/
def alternativauftragErfuellt (tag : Datum) (r : Reaktion) (fristgerecht : Wertung) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (match r with
    | .hergestellt | .zulaessigerAntrag => fristgerecht
    | .unzulaessigerAntrag | .nichts => .nein)

/-- § 138 Abs 3: Unmittelbare Anordnung bei drohender Gefahr, nur in den Fällen des Abs 1.
    @key p138/abs3 -/
def sofortmassnahme (auftrag : Auftrag) (gefahrMensch gefahrUmwelt : Wertung) : Wertung :=
  match auftrag with
  | .nachAbs1 => gefahrMensch.oder gefahrUmwelt
  | .offen | .nachParagraph121 => if gefahrMensch.oder gefahrUmwelt = .nein then .nein else .offen
  | .keiner | .alternativ | .keinAlternativauftrag | .nichtGeregelt => .nein

/-- Die Angaben zur Haftung des Liegenschaftseigentümers nach Abs 4; die letzten beiden sind nur für Altfälle nötig (§ 31 Abs 6). -/
structure Eigentuemer where
  /-- Kann der nach Abs 1 Verpflichtete beauftragt oder zum Kostenersatz herangezogen werden? -/
  primaerHeranziehbar : Wertung
  ausdruecklichGestattet : Wertung
  zugestimmt : Wertung
  freiwilligGeduldet : Wertung
  zumutbareAbwehrUnterlassen : Wertung
  aufEigenemBodenAusdruecklichGestattet : Wertung
  vorteilDurchVerguetung : Wertung

/-- § 138 Abs 4 Satz 1: die Voraussetzung in der Person, je nach Art: Gestattung bei Neuerung, Arbeit und Bodenverunreinigung; Zustimmung oder Duldung samt Unterlassen bei Ablagerungen (VwGH 2000/07/0023).
    Für Missstände und Messeinrichtungen nennt Abs 4 keine Haftung. -/
def voraussetzung (art : Uebertretung) (a : Eigentuemer) : Wertung :=
  match art with
  | .neuerung | .unterlasseneArbeit | .bodenverunreinigung => a.ausdruecklichGestattet
  | .ablagerung => a.zugestimmt.oder (a.freiwilligGeduldet.und a.zumutbareAbwehrUnterlassen)
  | .missstaende | .messeinrichtung => .nein

/-- Haftung für eine neue (`alt = false`) oder vor dem 1. Juli 1990 entstandene Sache. -/
def haftungNachArt (alt : Bool) (art : Uebertretung) (oeffentlichesInteresse : Wertung) (p : Person) (a : Eigentuemer) : Haftung :=
  if a.primaerHeranziehbar = .ja then .nicht
  else
    let grund := oeffentlichesInteresse.und a.primaerHeranziehbar.nicht
    let altBedingungen : Wertung := if alt then a.aufEigenemBodenAusdruecklichGestattet.und a.vorteilDurchVerguetung else .ja
    match p with
    | .frueherer => .nicht
    | .eigentuemer => haftungAus alt (grund.und ((voraussetzung art a).und altBedingungen))
    | .rechtsnachfolger kenntnis vorgaenger =>
      if art = .ablagerung then
        let ohne := haftungAus alt (grund.und kenntnis)
        let mit' := haftungAus alt (grund.und (kenntnis.und vorgaenger))
        if alt then (if ohne = .nicht then .nicht else .offen)
        else if ohne = mit' then ohne else .offen
      else .nicht

/-- § 138 Abs 4 samt § 31 Abs 6: Kann an Stelle des Verpflichteten dem Liegenschaftseigentümer oder Rechtsnachfolger der Auftrag erteilt werden („kann“: Ermessen)? `entstehung`: Tag, an dem die Sache entstand
    (`none`: unbekannt, dann nur bei Übereinstimmung). Die Haftung geht nur auf Ablagerungen auch auf Rechtsnachfolger über.
    @key p138/abs4/satz1
    @key p138/abs4/satz2
    @key p138/abs4/satz3 -/
def eigentuemerHaftung138 (tag : Datum) (entstehung : Option Datum) (art : Uebertretung) (oeffentlichesInteresse : Wertung) (p : Person) (a : Eigentuemer) : Option Haftung :=
  if Datum.lt tag stand then none
  else some (match entstehung with
    | some d => if Datum.lt tag d then .offen else haftungNachArt (Datum.lt d altfallStichtag) art oeffentlichesInteresse p a
    | none => if haftungNachArt true art oeffentlichesInteresse p a = haftungNachArt false art oeffentlichesInteresse p a then haftungNachArt true art oeffentlichesInteresse p a else .offen)

/-- § 138 Abs 5 Satz 1: Aufgetragene Sicherungen nach lit b brauchen keine Bewilligung; für andere Maßnahmen sagt Abs 5 nichts.
    @key p138/abs5/satz1 -/
def bewilligungsfrei (m : Massnahme) : Wertung :=
  match m with
  | .sichern => .ja
  | .offen => .offen
  | .beseitigenOderNachholen | .missstaendeBeheben | .wiederherstellen => .offen

/-- Öffentliches Interesse oder Verlangen eines Betroffenen führen zum Auftrag nach Abs 1, sonst bei Neuerung und Arbeit zum Alternativauftrag; scheidet die Bewilligung aus, nicht. -/
theorem wrg_auftrag138_stufen :
    auftrag stand .ja .neuerung .ja .nein .nein .nein .nein = some .nachAbs1 ∧ auftrag stand .ja .neuerung .nein .ja .ja .nein .nein = some .nachAbs1 ∧
    auftrag stand .ja .neuerung .nein .ja .nein .nein .nein = some .alternativ ∧ auftrag stand .ja .unterlasseneArbeit .nein .nein .nein .nein .nein = some .alternativ ∧
    auftrag stand .ja .neuerung .nein .nein .nein .nein .ja = some .keinAlternativauftrag ∧ auftrag stand .ja .neuerung .offen .nein .nein .nein .nein = some .offen ∧
    auftrag stand .ja .neuerung .nein .nein .nein .ja .nein = some .nachParagraph121 ∧ auftrag stand .ja .ablagerung .nein .nein .nein .nein .nein = some .nichtGeregelt ∧
    auftrag stand .nein .neuerung .ja .ja .ja .nein .nein = some .keiner ∧ auftrag stand .offen .neuerung .ja .ja .ja .nein .nein = some .offen ∧
    auftrag ⟨1999, 12, 31⟩ .ja .neuerung .ja .ja .ja .nein .nein = none := by decide

/-- Betroffen ist, wer ein bestehendes Recht, ein Fischereirecht oder ein Einforstungsrecht hat; sonst niemand. -/
theorem wrg_betroffene138_abschliessend :
    betroffen .ja .nein .nein = .ja ∧ betroffen .nein .ja .nein = .ja ∧ betroffen .nein .nein .ja = .ja ∧ betroffen .nein .nein .nein = .nein ∧ betroffen .nein .offen .nein = .offen := by decide

/-- Sicherung statt Beseitigung nur bei Ablagerung oder Bodenverunreinigung und nur, wenn die Beseitigung nicht möglich oder unverhältnismäßig ist; nur die Sicherung ist sicher bewilligungsfrei. -/
theorem wrg_massnahme138_faelle :
    massnahme .ablagerung .ja .nein = .sichern ∧ massnahme .bodenverunreinigung .nein .ja = .sichern ∧ massnahme .ablagerung .nein .nein = .beseitigenOderNachholen ∧
    massnahme .neuerung .ja .ja = .beseitigenOderNachholen ∧ massnahme .ablagerung .offen .nein = .offen ∧ massnahme .missstaende .nein .nein = .missstaendeBeheben ∧
    massnahme .messeinrichtung .nein .nein = .wiederherstellen ∧ bewilligungsfrei .sichern = .ja ∧ bewilligungsfrei .beseitigenOderNachholen = .offen := by decide

/-- Fristgerecht hergestellt oder zulässig angesucht erfüllt den Alternativauftrag; ein unzulässiger Antrag nie. -/
theorem wrg_alternativ138_erfuellt :
    alternativauftragErfuellt stand .hergestellt .ja = some .ja ∧ alternativauftragErfuellt stand .zulaessigerAntrag .ja = some .ja ∧
    alternativauftragErfuellt stand .zulaessigerAntrag .nein = some .nein ∧ alternativauftragErfuellt stand .unzulaessigerAntrag .ja = some .nein ∧
    alternativauftragErfuellt stand .nichts .ja = some .nein ∧ alternativauftragErfuellt ⟨1999, 12, 31⟩ .nichts .ja = none := by decide

/-- Sofortmaßnahmen nur in den Fällen des Abs 1 und nur bei Gefahr. -/
theorem wrg_gefahr138_nur_abs1 :
    sofortmassnahme .nachAbs1 .ja .nein = .ja ∧ sofortmassnahme .nachAbs1 .nein .ja = .ja ∧ sofortmassnahme .nachAbs1 .nein .nein = .nein ∧
    sofortmassnahme .alternativ .ja .ja = .nein ∧ sofortmassnahme .offen .ja .nein = .offen ∧ sofortmassnahme .offen .nein .nein = .nein ∧ sofortmassnahme .keiner .ja .ja = .nein := by decide

/-- Beispielangaben. -/
def beispiel (primaer gestattet zu geduldet unterlassen boden vorteil : Wertung) : Eigentuemer :=
  { primaerHeranziehbar := primaer, ausdruecklichGestattet := gestattet, zugestimmt := zu, freiwilligGeduldet := geduldet, zumutbareAbwehrUnterlassen := unterlassen,
    aufEigenemBodenAusdruecklichGestattet := boden, vorteilDurchVerguetung := vorteil }

/-- Haftung nur, wenn der Verpflichtete nicht greifbar ist, das öffentliche Interesse sie verlangt und die Voraussetzung der Art erfüllt ist. -/
theorem wrg_eigentuemer138_faelle :
    eigentuemerHaftung138 ⟨1999, 12, 31⟩ (some ⟨1990, 8, 1⟩) .neuerung .ja .eigentuemer (beispiel .nein .ja .nein .nein .nein .nein .nein) = none ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .neuerung .ja .eigentuemer (beispiel .nein .ja .nein .nein .nein .nein .nein) = some .kann ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .neuerung .ja .eigentuemer (beispiel .nein .nein .ja .ja .ja .nein .nein) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja .eigentuemer (beispiel .nein .nein .ja .nein .nein .nein .nein) = some .kann ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja .eigentuemer (beispiel .nein .nein .nein .ja .nein .nein .nein) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .nein .eigentuemer (beispiel .nein .ja .ja .ja .ja .ja .ja) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja .eigentuemer (beispiel .ja .ja .ja .ja .ja .ja .ja) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .missstaende .ja .eigentuemer (beispiel .nein .ja .ja .ja .ja .ja .ja) = some .nicht := by decide

/-- Rechtsnachfolger haften nur für Ablagerungen und nur bei Kenntnis; ob der Vorgänger die Voraussetzungen erfüllt haben muss, ist offen. Altfälle brauchen Gestattung auf eigenem Boden und Vorteil. -/
theorem wrg_nachfolger138_faelle :
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja (.rechtsnachfolger .ja .ja) (beispiel .nein .nein .nein .nein .nein .nein .nein) = some .kann ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja (.rechtsnachfolger .ja .nein) (beispiel .nein .nein .nein .nein .nein .nein .nein) = some .offen ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja (.rechtsnachfolger .nein .ja) (beispiel .nein .ja .ja .ja .ja .ja .ja) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .neuerung .ja (.rechtsnachfolger .ja .ja) (beispiel .nein .ja .ja .ja .ja .ja .ja) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨1990, 6, 30⟩) .ablagerung .ja .eigentuemer (beispiel .nein .nein .ja .nein .nein .nein .nein) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨1990, 6, 30⟩) .ablagerung .ja .eigentuemer (beispiel .nein .nein .ja .nein .nein .ja .ja) = some .kannBegrenzt ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ none .ablagerung .ja .eigentuemer (beispiel .nein .nein .ja .nein .nein .ja .ja) = some .offen ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2030, 1, 1⟩) .ablagerung .ja .eigentuemer (beispiel .nein .nein .ja .nein .nein .nein .nein) = some .offen ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja .frueherer (beispiel .nein .ja .ja .ja .ja .ja .ja) = some .nicht := by decide

/-- Die Grenztage: die Fassung ab dem 1. Jänner 2000, eine Entstehung am Entscheidungstag zählt noch; Altfälle brauchen Gestattung und Vorteil. -/
theorem wrg_auftrag138_grenztage :
    auftrag ⟨2000, 1, 1⟩ .ja .neuerung .nein .nein .nein .nein .nein = some .alternativ ∧
    eigentuemerHaftung138 ⟨2000, 1, 1⟩ (some ⟨2000, 1, 1⟩) .neuerung .ja .eigentuemer (beispiel .nein .ja .nein .nein .nein .nein .nein) = some .kann ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨1990, 6, 30⟩) .ablagerung .ja .eigentuemer (beispiel .nein .nein .ja .nein .nein .ja .nein) = some .nicht ∧
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ none .ablagerung .nein .eigentuemer (beispiel .nein .nein .ja .nein .nein .nein .nein) = some .nicht ∧
    bewilligungsfrei .offen = .offen := by decide

/-- Was am 1. Juli 1990 entsteht, ist kein Altfall: die Zustimmung genügt ohne Gestattung und Vorteil. -/
theorem wrg_eigentuemer138_altfall_grenze :
    eigentuemerHaftung138 ⟨2020, 1, 1⟩ (some ⟨1990, 7, 1⟩) .ablagerung .ja .eigentuemer (beispiel .nein .nein .ja .nein .nein .nein .nein) = some .kann := by decide

end AustrianLawLean.WRG.Herstellung138
