import AustrianLawLean.GewO.Voraussetzungen8

/-!
# Gewerbeordnung: Ende und Übergang der Gewerbeberechtigung (§ 11 GewO 1994)

Geht eine Gesellschaft unter, endet ihr Gewerbe. Wird ein Unternehmen umgegründet (etwa verschmolzen oder in eine GmbH eingebracht), geht die Berechtigung auf den
Nachfolger über, wenn er die Voraussetzungen erfüllt und den Übergang binnen sechs Monaten der Behörde meldet.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 11 (`NOR40096300`) seit 27. Februar 2008. Davor gibt das Modul keine Antwort.

Zitate:
* **§ 11 GewO** (`NOR40096300`):
  * § 11 Abs 1: „Die Gewerbeberechtigung einer juristischen Person endigt, wenn die juristische Person untergeht.“
  * § 11 Abs 2 Satz 1: „Die Gewerbeberechtigung einer eingetragenen Personengesellschaft endigt, wenn keine Liquidation stattfindet, mit der Auflösung der Gesellschaft, sonst im Zeitpunkt der Beendigung der Liquidation; die Gewerbeberechtigung einer eingetragenen Personengesellschaft endigt nicht, wenn die Gesellschaft fortgesetzt wird.“
  * § 11 Abs 2 Satz 2: „Der Liquidator hat die Beendigung der Liquidation innerhalb von zwei Wochen der Bezirksverwaltungsbehörde anzuzeigen.“
  * § 11 Abs 3: „Die Gewerbeberechtigung einer eingetragenen Personengesellschaft geht mit dem Ausscheiden des letzten Mitgesellschafters auf den verbleibenden Gesellschafter über, wenn dieser die Voraussetzungen für die Ausübung des betreffenden Gewerbes erfüllt. Abs. 5 und 6 gelten sinngemäß mit der Maßgabe, dass der verbleibende Gesellschafter den Übergang der Gewerbeberechtigung innerhalb von sechs Monaten nach dem Ausscheiden des letzten Mitgesellschafters der Behörde (§ 345 Abs. 1) anzuzeigen hat.“
  * § 11 Abs 4 Satz 1: „Bei Umgründungen (Verschmelzungen, Umwandlungen, Einbringungen, Zusammenschlüssen, Realteilungen und Spaltungen) geht die ursprüngliche Berechtigung zur Gewerbeausübung auf den Nachfolgeunternehmer (Rechtsnachfolger) nach Maßgabe der in den Abs. 5 und 6 festgelegten Bestimmungen über.“
  * § 11 Abs 4 Satz 2: „Zu den Umgründungen zählt auch die Einbringung von Unternehmen in eine zu diesem Zweck gegründete eingetragene Personengesellschaft.“
  * § 11 Abs 4 Satz 3: „Die Bestimmungen des ersten Satzes sind auch in dem Fall anzuwenden, dass in Entsprechung des § 8 Abs. 3 UGB die Eintragung einer Gesellschaft bürgerlichen Rechts (§§ 1175ff ABGB) in das Firmenbuch als eingetragene Personengesellschaft erfolgt.“
  * § 11 Abs 5 Satz 1: „Die Berechtigung zur weiteren Gewerbeausübung im Sinne des Abs. 4 entsteht mit dem Zeitpunkt der Eintragung der Umgründung im Firmenbuch, wenn der Nachfolgeunternehmer (Rechtsnachfolger) die Voraussetzungen für die Ausübung des betreffenden Gewerbes erfüllt.“
  * § 11 Abs 5 Satz 2: „Der Nachfolgeunternehmer (Rechtsnachfolger) hat der Behörde (§ 345 Abs. 1) den Übergang unter Anschluß der entsprechenden Belege längstens innerhalb von sechs Monaten nach Eintragung im Firmenbuch anzuzeigen.“
  * § 11 Abs 5 Satz 3: „Ist der Nachfolgeunternehmer (Rechtsnachfolger) eine eingetragene Personengesellschaft oder eine juristische Person, so ist § 9 Abs. 2 erster Satz sinngemäß anzuwenden.“
  * § 11 Abs 6 Satz 1: „Die Berechtigung des Nachfolgeunternehmers (Rechtsnachfolgers) endigt nach Ablauf von sechs Monaten ab Eintragung der Umgründung im Firmenbuch, wenn er innerhalb dieser Frist den Rechtsübergang nicht angezeigt hat oder im Fall des Abs. 5 letzter Satz kein Geschäftsführer innerhalb dieser Frist bestellt wurde.“
  * § 11 Abs 6 Satz 2: „Handelt es sich um ein im § 95 genanntes Gewerbe, so endigt die Gewerbeberechtigung dann nicht nach Ablauf von sechs Monaten, wenn die Genehmigung der Bestellung des Geschäftsführers innerhalb der Frist von sechs Monaten beantragt wurde, jedoch erst nach Ablauf dieser Frist erteilt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026): ‚GewO 1994 §11‘ `--gericht Vwgh` 10 Treffer; ‚AVG §33‘ mit den Suchworten ‚materiellrechtliche Frist‘ 12 Treffer (10 gezeigt).

* **VwGH 2003/04/0138** (`ECLI:AT:VWGH:2004:2003040138.X05`): Die Beendigung ist unmittelbare Folge der innerhalb der Frist unterlassenen Anzeige; »Bei der Frist des § 11 Abs. 5 GewO 1994 handelt es sich daher um eine materiell-rechtliche.«
  Eine Regel zur Verschiebung eines Fristendes an einem Wochenende enthält der Rechtssatz nicht.
* **VwGH Ra 2020/03/0040** (`ECLI:AT:VWGH:2021:RA2020030040.L01`): Der Übergang tritt nur ein, wenn der Nachfolger die Voraussetzungen besitzt; »die bloße Anzeige vermag diese Nachweispflicht nicht zu ersetzen.«
  Darum ist eine Anzeige ohne Belege hier offen.

## Befunde

* **Die Berechtigung entsteht mit der Eintragung, nur wenn der Nachfolger die Voraussetzungen erfüllt (`umgruendung_braucht_voraussetzungen`).**
* **Ohne Anzeige endet sie sechs Monate nach der Eintragung; die Anzeige macht das Ende nicht mehr ungeschehen (`anzeige_nach_sechs_monaten`).**
* **Beim Gewerbe nach § 95 schadet eine späte Genehmigung des Geschäftsführers nicht, wenn sie rechtzeitig beantragt war (`paragraf95_antrag_rettet`).**
* **Eine fortgesetzte Personengesellschaft verliert ihr Gewerbe nicht durch die Auflösung (`fortsetzung`).**

## Annahmen

* Fristen in Monaten enden mit dem Tag gleicher Zahl (§ 32 Abs 2 AVG). Ob das Ende an einem freien Tag auf den nächsten Werktag rückt, ist nicht belegt: Zwischen beiden Tagen ist das Ergebnis offen.
* Am Tag der Auflösung oder Beendigung der Liquidation selbst ist das Ergebnis offen.

## Nicht modelliert

* Welche Vorgänge nach dem Gesellschaftsrecht eine Umgründung sind (Eingabe `Vorgang11`), die Belege im Einzelnen und die Entziehung nach § 88.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 GewO, VwGH 2003/04/0138, Ra 2020/03/0040 | `umgruendung_braucht_voraussetzungen`, `anzeige_nach_sechs_monaten`, `paragraf95_antrag_rettet`, `fortsetzung`

namespace AustrianLawLean.GewO.Uebergang11

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Voraussetzungen8 (Rechtsform eingetragenePersonengesellschaft)

/-- Beginn der gelesenen Fassung des § 11. -/
def fassung11 : Datum := ⟨2008, 2, 27⟩

/-- Ob die Gewerbeberechtigung noch besteht. -/
inductive Stand11 where
  | besteht
  | beendet
  /-- Am Tag des Ereignisses selbst oder innerhalb eines offenen Fristendes. -/
  | offen
  /-- Die Rechtsform fällt nicht unter diesen Absatz. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Ein Ereignis, mit dem eine Berechtigung endet: vorher besteht sie, am Tag offen, danach beendet. -/
def nachEreignis (tag ereignis : Datum) : Stand11 :=
  if Datum.lt tag ereignis then .besteht else if tag = ereignis then .offen else .beendet

/-- **§ 11 Abs 1:** Die Gewerbeberechtigung einer juristischen Person endet mit ihrem Untergang.
    * @key 10007517/p11/abs1 -/
def standJuristischePerson (tag : Datum) (form : Rechtsform) (untergang : Option Datum) : Option Stand11 :=
  seit fassung11 tag (match form with
    | .juristisch => match untergang with
      | none => .besteht
      | some u => nachEreignis tag u
    | _ => .nichtErfasst)

/-- Das Schicksal einer aufgelösten Personengesellschaft. -/
inductive Abwicklung11 where
  /-- Keine Liquidation: Ende mit der Auflösung. -/
  | ohneLiquidation
  /-- Liquidation; Ende mit ihrer Beendigung (noch offen: `none`). -/
  | liquidation (beendet : Option Datum)
  /-- Die Gesellschaft wird fortgesetzt. -/
  | fortgesetzt
  deriving DecidableEq, Repr

/-- **§ 11 Abs 2 Satz 1:** Ohne Liquidation endet die Berechtigung mit der Auflösung, sonst mit der Beendigung der Liquidation; bei Fortsetzung nicht.
    * @key 10007517/p11/abs2/satz1 -/
def standPersonengesellschaft (tag : Datum) (form : Rechtsform) (aufgeloest : Option Datum) (abwicklung : Abwicklung11) : Option Stand11 :=
  seit fassung11 tag (
    if !eingetragenePersonengesellschaft form then .nichtErfasst
    else match aufgeloest with
      | none => .besteht
      | some a => match abwicklung with
        | .fortgesetzt => .besteht
        | .ohneLiquidation => nachEreignis tag a
        | .liquidation none => .besteht
        | .liquidation (some e) => nachEreignis tag e)

/-- **§ 11 Abs 2 Satz 2:** Der Liquidator hat die Beendigung der Liquidation binnen zwei Wochen der Bezirksverwaltungsbehörde anzuzeigen. Ist die Anzeige am `tag` rechtzeitig?
    * @key 10007517/p11/abs2/satz2 -/
def liquidatorAnzeige (beendigung tag : Datum) : Option Wertung :=
  seit fassung11 tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage beendigung 14) tag)

/-- Die Vorgänge, die § 11 Abs 4 anführt, und alle anderen. -/
inductive Vorgang11 where
  | verschmelzung
  | umwandlung
  | einbringung
  | zusammenschluss
  | realteilung
  | spaltung
  /-- Einbringung von Unternehmen in eine zu diesem Zweck gegründete eingetragene Personengesellschaft (Satz 2). -/
  | einbringungInNeuePersonengesellschaft
  /-- Eintragung einer Gesellschaft bürgerlichen Rechts als OG oder KG nach § 8 Abs 3 UGB (Satz 3). -/
  | eintragungGesbr
  | andererVorgang
  deriving DecidableEq, Repr

/-- **§ 11 Abs 4:** Ob der Vorgang zu den Umgründungen (oder dem gleichgestellten Fall) zählt.
    * @key 10007517/p11/abs4/satz1
    * @key 10007517/p11/abs4/satz2
    * @key 10007517/p11/abs4/satz3 -/
def istUmgruendung : Vorgang11 → Bool
  | .andererVorgang => false
  | _ => true

/-- Die Anzeige des Übergangs. -/
structure Anzeige11 where
  tag : Datum
  /-- Unter Anschluss der entsprechenden Belege. -/
  mitBelegen : Bool
  deriving DecidableEq, Repr

/-- Die Eingaben zum Nachfolger (Abs 5 und 6), bei Abs 3 sinngemäß zum verbleibenden Gesellschafter. -/
structure Folgedaten11 where
  /-- Er erfüllt die Voraussetzungen der Ausübung. -/
  erfuelltVoraussetzungen : Wertung
  anzeige : Option Anzeige11
  /-- Er ist eine eingetragene Personengesellschaft oder juristische Person (Abs 5 Satz 3). -/
  gesellschaft : Bool
  /-- Tag der Bestellung des Geschäftsführers. -/
  geschaeftsfuehrerBestellt : Option Datum
  /-- Ein im § 95 genanntes Gewerbe. -/
  paragraf95 : Bool
  /-- Tag des Antrags auf Genehmigung des Geschäftsführers. -/
  genehmigungBeantragt : Option Datum
  /-- Die Genehmigung ist erteilt. -/
  genehmigungErteilt : Bool
  deriving DecidableEq, Repr

/-- Die Eingaben zum Übergang auf den Nachfolger. -/
structure Uebergang11Fall extends Folgedaten11 where
  vorgang : Vorgang11
  /-- Eintragung der Umgründung im Firmenbuch. -/
  eintragung : Datum
  deriving DecidableEq, Repr

/-- Ergebnis zum Übergang. -/
inductive Folge11 where
  /-- Kein Umgründungsvorgang. -/
  | nichtErfasst
  /-- Die Eintragung steht noch bevor. -/
  | nochNichtEntstanden
  /-- Der Übergang tritt nicht ein. -/
  | keinUebergang
  /-- Entstanden; die sechs Monate laufen. -/
  | entstandenFristLaeuft
  /-- Entstanden und nach den sechs Monaten erhalten. -/
  | entstandenBleibt
  /-- Nach sechs Monaten beendet. -/
  | beendet
  | offen
  deriving DecidableEq, Repr

/-- Das rechnerische Ende der sechs Monate ab Eintragung. -/
def fristEnde11 (eintragung : Datum) : Datum := Datum.plusMonate eintragung 6

/-- War etwas rechtzeitig vor dem Fristende da? Ohne Eintrag: nein. -/
def rechtzeitigBis (ende : Datum) : Option Datum → Wertung
  | none => .nein
  | some t => rechtzeitigMitOderOhneVerschiebung ende t

/-- **§ 11 Abs 6 Satz 1 und 2:** Die Anzeige (mit Belegen, VwGH Ra 2020/03/0040) und bei Gesellschaften die Bestellung des Geschäftsführers: beides innerhalb der sechs Monate ab `start`; beim § 95-Gewerbe
    genügt für den Geschäftsführer der rechtzeitige Antrag auf Genehmigung, die erst danach erteilt wird. -/
def gehalten11 (start : Datum) (f : Folgedaten11) : Wertung :=
  let ende := fristEnde11 start
  let anzeige := match f.anzeige with
    | none => Wertung.nein
    | some a => if a.mitBelegen then rechtzeitigMitOderOhneVerschiebung ende a.tag
        else Wertung.und (rechtzeitigMitOderOhneVerschiebung ende a.tag) .offen
  let gf :=
    if !f.gesellschaft then Wertung.ja
    else Wertung.oder (rechtzeitigBis ende f.geschaeftsfuehrerBestellt)
      (if f.paragraf95 then Wertung.und (rechtzeitigBis ende f.genehmigungBeantragt)
          (if f.genehmigungErteilt then .ja else .offen) else .nein)
  Wertung.und anzeige gf

/-- § 11 Abs 5 und 6 ab dem Entstehen am `start` (Eintragung der Umgründung oder Ausscheiden des letzten Mitgesellschafters). -/
def folge11 (tag start : Datum) (f : Folgedaten11) : Folge11 :=
  if Datum.lt tag start then .nochNichtEntstanden
  else match f.erfuelltVoraussetzungen with
    | .nein => .keinUebergang
    | .offen => .offen
    | .ja => match rechtzeitigMitOderOhneVerschiebung (fristEnde11 start) tag with
      | .ja => .entstandenFristLaeuft
      | .offen => .offen
      | .nein => match gehalten11 start f with
        | .ja => .entstandenBleibt
        | .nein => .beendet
        | .offen => .offen

/-- **§ 11 Abs 5 und 6:** Stand der Berechtigung des Nachfolgers am `tag`.
    * @key 10007517/p11/abs5/satz1
    * @key 10007517/p11/abs5/satz2
    * @key 10007517/p11/abs6/satz1
    * @key 10007517/p11/abs6/satz2 -/
def nachfolger11 (tag : Datum) (f : Uebergang11Fall) : Option Folge11 :=
  seit fassung11 tag (
    if !istUmgruendung f.vorgang then .nichtErfasst else folge11 tag f.eintragung f.toFolgedaten11)

/-- **§ 11 Abs 3:** Beim Ausscheiden des letzten Mitgesellschafters geht die Berechtigung der Personengesellschaft auf den verbleibenden Gesellschafter über, wenn er die Voraussetzungen erfüllt. Abs 5 und
    6 gelten sinngemäß: Er zeigt den Übergang binnen sechs Monaten nach dem Ausscheiden an, und ist er eine Gesellschaft, braucht er in dieser Zeit auch den Geschäftsführer.
    * @key 10007517/p11/abs3 -/
def letzterGesellschafter (tag ausscheiden : Datum) (f : Folgedaten11) : Option Folge11 :=
  seit fassung11 tag (folge11 tag ausscheiden f)

/-- § 9 Abs 2 erster Satz sinngemäß (Abs 5 Satz 3), gebunden an den Stand der übergegangenen Berechtigung: Ist sie beendet oder nicht übergegangen, darf nicht ausgeübt werden. -/
def weiterNachFolge11 (tag start : Datum) (bestellt : Option Datum) (folge : Folge11) : Option AustrianLawLean.GewO.Voraussetzungen8.Weiter9 :=
  match folge with
  | .entstandenFristLaeuft | .entstandenBleibt => AustrianLawLean.GewO.Voraussetzungen8.weiterausuebung9 tag start .paragraf9OderAnderes bestellt none
  | .beendet | .keinUebergang => some .darfNicht
  | .nochNichtEntstanden | .nichtErfasst => some .nichtErfasst
  | .offen => match AustrianLawLean.GewO.Voraussetzungen8.weiterausuebung9 tag start .paragraf9OderAnderes bestellt none with
    | some .darfNicht => some .darfNicht
    | some _ => some .offen
    | none => none

/-- **§ 11 Abs 5 Satz 3:** Ist der Nachfolger eine Gesellschaft, darf er ohne Geschäftsführer bis zu dessen Bestellung, längstens sechs Monate ab Eintragung weiterausüben, wenn die Berechtigung übergegangen ist
    und besteht (`weiterNachFolge11`); ist er keine Gesellschaft oder kein Umgründungsnachfolger, sagt dieser Satz nichts.
    * @key 10007517/p11/abs5/satz3 -/
def nachfolgerOhneGeschaeftsfuehrer (tag : Datum) (f : Uebergang11Fall) : Option AustrianLawLean.GewO.Voraussetzungen8.Weiter9 :=
  if f.gesellschaft && istUmgruendung f.vorgang then
    (nachfolger11 tag f).bind (weiterNachFolge11 tag f.eintragung f.geschaeftsfuehrerBestellt)
  else none

/-- **§ 11 Abs 3 mit Abs 5 Satz 3:** Dasselbe für den verbleibenden Gesellschafter, der eine Gesellschaft ist, ab dem Ausscheiden. -/
def verbleibenderOhneGeschaeftsfuehrer (tag ausscheiden : Datum) (f : Folgedaten11) : Option AustrianLawLean.GewO.Voraussetzungen8.Weiter9 :=
  if f.gesellschaft then (letzterGesellschafter tag ausscheiden f).bind (weiterNachFolge11 tag ausscheiden f.geschaeftsfuehrerBestellt)
  else none

/-! ## Sätze -/

private def fall (erfuellt : Wertung) (anzeige : Option Anzeige11) : Uebergang11Fall :=
  { vorgang := .verschmelzung, eintragung := ⟨2026, 3, 16⟩, erfuelltVoraussetzungen := erfuellt, anzeige := anzeige, gesellschaft := false, geschaeftsfuehrerBestellt := none,
    paragraf95 := false, genehmigungBeantragt := none, genehmigungErteilt := false }

/-- **§ 11 Abs 4 und 5:** Kein Umgründungsvorgang ist nicht erfasst; ohne Voraussetzungen geht nichts über; unbekannt bleibt offen. -/
theorem umgruendung_braucht_voraussetzungen :
    nachfolger11 ⟨2026, 4, 1⟩ (fall .ja none) = some .entstandenFristLaeuft ∧
    nachfolger11 ⟨2026, 4, 1⟩ (fall .nein none) = some .keinUebergang ∧
    nachfolger11 ⟨2026, 4, 1⟩ (fall .offen none) = some .offen ∧
    nachfolger11 ⟨2026, 3, 1⟩ (fall .ja none) = some .nochNichtEntstanden ∧
    nachfolger11 ⟨2026, 4, 1⟩ { fall .ja none with vorgang := .andererVorgang } = some .nichtErfasst ∧
    nachfolger11 ⟨2008, 2, 26⟩ (fall .ja none) = none := by decide

/-- **§ 11 Abs 6:** Die Frist endet am 16. September 2026. Am 17. ist ohne Anzeige beendet, mit rechtzeitiger Anzeige (mit Belegen) erhalten, mit einer verspäteten beendet; ohne Belege offen. -/
theorem anzeige_nach_sechs_monaten :
    nachfolger11 ⟨2026, 9, 16⟩ (fall .ja none) = some .entstandenFristLaeuft ∧
    nachfolger11 ⟨2026, 9, 17⟩ (fall .ja none) = some .beendet ∧
    nachfolger11 ⟨2026, 10, 1⟩ (fall .ja (some ⟨⟨2026, 9, 16⟩, true⟩)) = some .entstandenBleibt ∧
    nachfolger11 ⟨2026, 10, 1⟩ (fall .ja (some ⟨⟨2026, 9, 17⟩, true⟩)) = some .beendet ∧
    nachfolger11 ⟨2026, 10, 1⟩ (fall .ja (some ⟨⟨2026, 9, 16⟩, false⟩)) = some .offen ∧
    nachfolger11 ⟨2026, 10, 1⟩ (fall .ja (some ⟨⟨2026, 9, 17⟩, false⟩)) = some .beendet := by decide

/-- Fällt das Ende auf einen Samstag (Eintragung 19. März 2026, Ende 19. September), ist am 21. September offen. -/
theorem sechs_monate_samstag :
    nachfolger11 ⟨2026, 9, 21⟩ { fall .ja none with eintragung := ⟨2026, 3, 19⟩ } = some .offen ∧
    nachfolger11 ⟨2026, 9, 22⟩ { fall .ja none with eintragung := ⟨2026, 3, 19⟩ } = some .beendet := by decide

private def gesellschaftsfall (bestellt : Option Datum) (p95 : Bool) (antrag : Option Datum) (erteilt : Bool) : Uebergang11Fall :=
  { vorgang := .einbringung, eintragung := ⟨2026, 3, 16⟩, erfuelltVoraussetzungen := .ja, anzeige := some ⟨⟨2026, 9, 1⟩, true⟩, gesellschaft := true, geschaeftsfuehrerBestellt := bestellt,
    paragraf95 := p95, genehmigungBeantragt := antrag, genehmigungErteilt := erteilt }

private def rest (erfuellt : Wertung) (anzeige : Option Anzeige11) : Folgedaten11 := (fall erfuellt anzeige).toFolgedaten11
private def restGesellschaft (bestellt : Option Datum) : Folgedaten11 := (gesellschaftsfall bestellt false none false).toFolgedaten11

/-- **§ 11 Abs 6 Satz 2:** Eine Gesellschaft ohne Geschäftsführer verliert die Berechtigung; beim § 95-Gewerbe rettet der rechtzeitige Antrag, wenn die Genehmigung erteilt wird (ungeklärt, solange nicht). -/
theorem paragraf95_antrag_rettet :
    nachfolger11 ⟨2026, 10, 1⟩ (gesellschaftsfall none false none false) = some .beendet ∧
    nachfolger11 ⟨2026, 10, 1⟩ (gesellschaftsfall (some ⟨2026, 9, 16⟩) false none false) = some .entstandenBleibt ∧
    nachfolger11 ⟨2026, 10, 1⟩ (gesellschaftsfall (some ⟨2026, 9, 17⟩) false none false) = some .beendet ∧
    nachfolger11 ⟨2026, 10, 1⟩ (gesellschaftsfall none true (some ⟨2026, 9, 16⟩) true) = some .entstandenBleibt ∧
    nachfolger11 ⟨2026, 10, 1⟩ (gesellschaftsfall none true (some ⟨2026, 9, 16⟩) false) = some .offen ∧
    nachfolger11 ⟨2026, 10, 1⟩ (gesellschaftsfall none true (some ⟨2026, 9, 17⟩) true) = some .beendet ∧
    nachfolger11 ⟨2026, 10, 1⟩ (gesellschaftsfall none false (some ⟨2026, 9, 16⟩) true) = some .beendet := by decide

/-- **§ 11 Abs 5 Satz 3:** Nur der Gesellschaftsnachfolger hat die Übergangsfrist ohne Geschäftsführer, und nur solange die Berechtigung besteht: Ohne Voraussetzungen oder nach der versäumten Anzeige darf er nicht. -/
theorem nachfolger_ohne_gf :
    nachfolgerOhneGeschaeftsfuehrer ⟨2026, 9, 16⟩ (gesellschaftsfall none false none false) = some .darfOhne ∧
    nachfolgerOhneGeschaeftsfuehrer ⟨2026, 9, 17⟩ (gesellschaftsfall none false none false) = some .darfNicht ∧
    nachfolgerOhneGeschaeftsfuehrer ⟨2026, 4, 1⟩ { gesellschaftsfall none false none false with erfuelltVoraussetzungen := .nein } = some .darfNicht ∧
    nachfolgerOhneGeschaeftsfuehrer ⟨2026, 4, 1⟩ { gesellschaftsfall none false none false with erfuelltVoraussetzungen := .offen } = some .offen ∧
    nachfolgerOhneGeschaeftsfuehrer ⟨2026, 10, 1⟩ { gesellschaftsfall none false none false with erfuelltVoraussetzungen := .offen } = some .darfNicht ∧
    nachfolgerOhneGeschaeftsfuehrer ⟨2026, 3, 1⟩ (gesellschaftsfall none false none false) = some .nichtErfasst ∧
    nachfolgerOhneGeschaeftsfuehrer ⟨2026, 9, 17⟩ (fall .ja none) = none := by decide

/-- **§ 11 Abs 3:** Ist der verbleibende Gesellschafter eine Gesellschaft ohne Geschäftsführer, endet die Berechtigung trotz rechtzeitiger Anzeige nach sechs Monaten; mit rechtzeitig bestelltem Geschäftsführer bleibt
    sie, bis dahin darf er ohne ausüben. -/
theorem verbleibende_gesellschaft :
    letzterGesellschafter ⟨2026, 10, 1⟩ ⟨2026, 3, 16⟩ (restGesellschaft none) = some .beendet ∧
    letzterGesellschafter ⟨2026, 10, 1⟩ ⟨2026, 3, 16⟩ (restGesellschaft (some ⟨2026, 9, 16⟩)) = some .entstandenBleibt ∧
    verbleibenderOhneGeschaeftsfuehrer ⟨2026, 9, 16⟩ ⟨2026, 3, 16⟩ (restGesellschaft none) = some .darfOhne ∧
    verbleibenderOhneGeschaeftsfuehrer ⟨2026, 9, 17⟩ ⟨2026, 3, 16⟩ (restGesellschaft none) = some .darfNicht ∧
    verbleibenderOhneGeschaeftsfuehrer ⟨2026, 9, 16⟩ ⟨2026, 3, 16⟩ (rest .ja none) = none := by decide

/-- **§ 11 Abs 1:** Nur juristische Personen; am Tag des Untergangs offen. -/
theorem untergang_juristische_person :
    standJuristischePerson ⟨2026, 1, 1⟩ .juristisch none = some .besteht ∧
    standJuristischePerson ⟨2026, 1, 1⟩ .juristisch (some ⟨2026, 2, 1⟩) = some .besteht ∧
    standJuristischePerson ⟨2026, 2, 1⟩ .juristisch (some ⟨2026, 2, 1⟩) = some .offen ∧
    standJuristischePerson ⟨2026, 2, 2⟩ .juristisch (some ⟨2026, 2, 1⟩) = some .beendet ∧
    standJuristischePerson ⟨2026, 2, 2⟩ .natuerlich (some ⟨2026, 2, 1⟩) = some .nichtErfasst := by decide

/-- **§ 11 Abs 2 Satz 1:** Ohne Liquidation mit der Auflösung, mit Liquidation mit deren Ende, bei Fortsetzung nie. -/
theorem fortsetzung :
    standPersonengesellschaft ⟨2026, 3, 1⟩ .offeneGesellschaft (some ⟨2026, 2, 1⟩) .ohneLiquidation = some .beendet ∧
    standPersonengesellschaft ⟨2026, 3, 1⟩ .offeneGesellschaft (some ⟨2026, 2, 1⟩) (.liquidation none) = some .besteht ∧
    standPersonengesellschaft ⟨2026, 3, 1⟩ .kommanditgesellschaft (some ⟨2026, 2, 1⟩) (.liquidation (some ⟨2026, 2, 28⟩)) = some .beendet ∧
    standPersonengesellschaft ⟨2026, 3, 1⟩ .kommanditgesellschaft (some ⟨2026, 2, 1⟩) (.liquidation (some ⟨2026, 3, 2⟩)) = some .besteht ∧
    standPersonengesellschaft ⟨2026, 3, 1⟩ .offeneGesellschaft (some ⟨2026, 2, 1⟩) .fortgesetzt = some .besteht ∧
    standPersonengesellschaft ⟨2026, 3, 1⟩ .juristisch (some ⟨2026, 2, 1⟩) .ohneLiquidation = some .nichtErfasst := by decide

/-- **§ 11 Abs 2 Satz 2 und Abs 3:** Zwei Wochen für den Liquidator (15. Juni 2026 ein Montag), sechs Monate für den letzten Gesellschafter. -/
theorem zwei_wochen_und_letzter :
    liquidatorAnzeige ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some .ja ∧ liquidatorAnzeige ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some .nein ∧
    letzterGesellschafter ⟨2026, 3, 20⟩ ⟨2026, 3, 16⟩ (rest .ja none) = some .entstandenFristLaeuft ∧
    letzterGesellschafter ⟨2026, 9, 17⟩ ⟨2026, 3, 16⟩ (rest .ja none) = some .beendet ∧
    letzterGesellschafter ⟨2026, 9, 17⟩ ⟨2026, 3, 16⟩ (rest .ja (some ⟨⟨2026, 9, 16⟩, true⟩)) = some .entstandenBleibt ∧
    letzterGesellschafter ⟨2026, 9, 17⟩ ⟨2026, 3, 16⟩ (rest .ja (some ⟨⟨2026, 9, 16⟩, false⟩)) = some .offen ∧
    letzterGesellschafter ⟨2026, 9, 17⟩ ⟨2026, 3, 16⟩ (rest .nein none) = some .keinUebergang ∧
    letzterGesellschafter ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ (rest .ja none) = some .nochNichtEntstanden := by decide

/-- Jede Funktion antwortet erst ab dem Beginn der gelesenen Fassung: beide Grenztage. -/
theorem stichtage_uebergang11 :
    (((standJuristischePerson ⟨2008, 2, 26⟩ .juristisch none).isNone && (standJuristischePerson ⟨2008, 2, 27⟩ .juristisch none).isSome) &&
    ((standPersonengesellschaft ⟨2008, 2, 26⟩ .offeneGesellschaft none .fortgesetzt).isNone && (standPersonengesellschaft ⟨2008, 2, 27⟩ .offeneGesellschaft none .fortgesetzt).isSome) &&
    ((nachfolger11 ⟨2008, 2, 26⟩ (fall .ja none)).isNone && (nachfolger11 ⟨2008, 2, 27⟩ (fall .ja none)).isSome) &&
    ((letzterGesellschafter ⟨2008, 2, 26⟩ ⟨2000, 1, 1⟩ (rest .ja none)).isNone && (letzterGesellschafter ⟨2008, 2, 27⟩ ⟨2000, 1, 1⟩ (rest .ja none)).isSome)) = true := by decide

/-- **§ 11:** Am Tag der Eintragung und des Ausscheidens läuft die Frist; ohne Auflösung besteht die Berechtigung; eine verspätete Anzeige des letzten Gesellschafters rettet nicht. -/
theorem raender_p11 :
    nachfolger11 ⟨2026, 3, 16⟩ (fall .ja none) = some .entstandenFristLaeuft ∧
    letzterGesellschafter ⟨2026, 3, 16⟩ ⟨2026, 3, 16⟩ (rest .ja none) = some .entstandenFristLaeuft ∧
    standPersonengesellschaft ⟨2026, 3, 1⟩ .offeneGesellschaft none .ohneLiquidation = some .besteht ∧
    letzterGesellschafter ⟨2026, 10, 1⟩ ⟨2026, 3, 16⟩ (rest .ja (some ⟨⟨2026, 9, 17⟩, true⟩)) = some .beendet := by decide

end AustrianLawLean.GewO.Uebergang11
