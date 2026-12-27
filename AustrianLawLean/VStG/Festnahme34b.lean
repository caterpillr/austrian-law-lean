import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.PersFrBVG.Festnahme
import AustrianLawLean.AVG.Fristen

/-!
# Identitätsfeststellung, Festnahme, Rechtsbelehrung und Zwang (§§ 34b, 35, 36, 36a, 39a VStG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 34b (`NOR40205665`), § 35
(`NOR40206148`), § 36 (`NOR40261211`), § 36a (`NOR40205667`), § 39a (`NOR40205668`). § 34b und § 39a seit 1. Jänner 2019 (§ 69 Abs 20 Z 2);
§ 36 Abs 1, 3 und 4 und § 36a in der Fassung von BGBl. I Nr. 57/2018, § 36 Abs 1 Satz 3 in der von BGBl. I Nr. 34/2024 (§ 69 Abs 23).
Gerechnet wird die geltende Fassung; frühere Fassungen sind nicht gelesen.

Verweisnorm: Aus § 53c (`NOR40205671`) werden nur Abs 4 und 5 herangezogen
(Verweis des § 36 Abs 4); die übrigen Stellen des § 53c sind hier nicht zugeordnet.

Zitate:
* **§ 34b Satz 1 VStG:** „Die Organe des öffentlichen Sicherheitsdienstes sind zur Feststellung der Identität einer Person ermächtigt, wenn diese auf frischer Tat betreten oder unmittelbar danach entweder glaubwürdig der Tatbegehung beschuldigt oder mit Gegenständen betreten wird, die auf ihre Beteiligung an der Tat hinweisen.“
* **§ 34b Satz 2 VStG:** „§ 35 Abs. 2 und 3 des Sicherheitspolizeigesetzes – SPG, BGBl. Nr. 566/1991, ist sinngemäß anzuwenden.“
* **§ 35 Satz 1 VStG:** „Die Organe des öffentlichen Sicherheitsdienstes dürfen außer den gesetzlich besonders geregelten Fällen Personen, die auf frischer Tat betreten werden, zum Zweck ihrer Vorführung vor die Behörde festnehmen, wenn“
* **§ 35 Z 1 VStG:** „der Betretene dem anhaltenden Organ unbekannt ist, sich nicht ausweist und seine Identität auch sonst nicht sofort feststellbar ist oder“
* **§ 35 Z 2 VStG:** „begründeter Verdacht besteht, daß er sich der Strafverfolgung zu entziehen suchen werde, oder“
* **§ 35 Z 3 VStG:** „der Betretene trotz Abmahnung in der Fortsetzung der strafbaren Handlung verharrt oder sie zu wiederholen sucht.“
* **§ 36 Abs 1 Satz 1 VStG:** „Jeder Festgenommene ist unverzüglich der nächsten sachlich zuständigen Behörde zu übergeben oder aber, wenn der Grund der Festnahme schon vorher wegfällt, freizulassen.“
* **§ 36 Abs 1 Satz 2 VStG:** „Die Behörde hat den Angehaltenen unverzüglich zu vernehmen.“
* **§ 36 Abs 1 Satz 3 VStG:** „Hat er von seinem Recht auf Beiziehung eines Verteidigers Gebrauch gemacht, so ist die Vernehmung bis zum Eintreffen des Verteidigers aufzuschieben, es sei denn, eine sofortige Vernehmung erscheint aus besonderen Gründen unbedingt erforderlich, um eine erhebliche Beeinträchtigung der Ermittlungen oder von Beweismitteln abzuwenden; eine solche Beschränkung des Rechts auf Beiziehung eines Verteidigers ist schriftlich festzuhalten.“
* **§ 36 Abs 1 Satz 4 VStG:** „Die Anhaltung darf keinesfalls länger als 24 Stunden dauern.“
* **§ 36 Abs 2 VStG:** „Für die Anhaltung gilt § 53c Abs. 1 und 2 sinngemäß; das Erfordernis genügenden Tageslichtes kann jedoch entfallen, sofern ausreichende künstliche Beleuchtung vorhanden ist.“
* **§ 36 Abs 3 Satz 1 VStG:** „Dem Festgenommenen ist ohne unnötigen Aufschub zu gestatten, einen Angehörigen (§ 36a AVG) oder eine sonstige Person seines Vertrauens zu verständigen und Kontakt mit einem Verteidiger aufzunehmen und diesen zu bevollmächtigen.“
* **§ 36 Abs 3 Satz 2 VStG:** „Einem Festgenommenen, der nicht österreichischer Staatsbürger ist, ist ferner zu gestatten, die konsularische Vertretung seines Heimatstaates unverzüglich von der Festnahme zu verständigen und mit dieser Kontakt aufzunehmen.“
* **§ 36 Abs 3 Satz 3 VStG:** „Bestehen gegen eine Verständigung durch den Festgenommenen selbst Bedenken, so hat die Behörde die Verständigung vorzunehmen.“
* **§ 36 Abs 4 Satz 1 VStG:** „Der Angehaltene darf von Angehörigen (§ 36a AVG), von seinem Verteidiger sowie von den konsularischen Vertretern seines Heimatstaates besucht werden.“
* **§ 36 Abs 4 Satz 2 VStG:** „Für den Brief- und Besuchsverkehr gilt § 53c Abs. 3 bis 5 sinngemäß.“
* **§ 53c Abs 4 VStG:** „Häftlinge dürfen innerhalb der Amtsstunden Besuche empfangen, soweit dies unter Berücksichtigung der erforderlichen Überwachung ohne Gefährdung der Sicherheit und Ordnung sowie ohne Beeinträchtigung des Dienstbetriebes möglich ist.“
* **§ 53c Abs 5 Satz 1 VStG:** „Der Brief- und Besuchsverkehr von Häftlingen mit inländischen Behörden und Rechtsbeiständen sowie mit Organen, die durch für Österreich verbindliche internationale Übereinkommen zum Schutz der Menschenrechte eingerichtet sind, darf weder beschränkt noch inhaltlich überwacht werden.“
* **§ 53c Abs 5 Satz 2 VStG:** „Das gleiche gilt für den Verkehr ausländischer Häftlinge mit konsularischen Vertretern ihres Heimatstaates.“
* **§ 36a Satz 1 VStG:** „Der Beschuldigte ist sogleich oder unmittelbar nach seiner Festnahme schriftlich in einer für ihn verständlichen Sprache über die Gründe seiner Festnahme und die gegen ihn erhobenen Anschuldigungen, über sein Recht auf Akteneinsicht, über sonstige wesentliche Rechte im Verfahren (§ 33 Abs. 2, § 36 Abs. 1 letzter Satz, Abs. 3 erster und zweiter Satz) und darüber zu informieren, dass er berechtigt ist, Zugang zu dringender medizinischer Versorgung zu erhalten.“
* **§ 36a Satz 2 VStG:** „Ist die schriftliche Belehrung in einer Sprache, die der Beschuldigte versteht, nicht verfügbar, so ist er mündlich unter Beiziehung eines Dolmetschers zu belehren und die schriftliche Übersetzung ist ihm nachzureichen.“
* **§ 36a Satz 3 VStG:** „Der Umstand der Belehrung ist schriftlich festzuhalten.“
* **§ 39a Satz 1 VStG:** „Die Organe des öffentlichen Sicherheitsdienstes sind ermächtigt, verhältnismäßigen und angemessenen Zwang anzuwenden, um die ihnen nach den §§ 34b, 35, 37a Abs. 3 und 39 Abs. 2 eingeräumten Befugnisse durchzusetzen.“
* **§ 39a Satz 2 VStG:** „Dabei haben sie unter Achtung der Menschenwürde und mit möglichster Schonung der Person vorzugehen.“
* **§ 39a Satz 3 VStG:** „Für den Waffengebrauch gelten die Bestimmungen des Waffengebrauchsgesetzes 1969, BGBl. Nr. 149/1969.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026, VwGH (erste acht Treffer; § 35 70, § 36 22, § 36a 5 Treffer), OGH (§ 35 drei Treffer; § 36, § 36a, § 39a keine) und VfGH
(§ 35 157 Treffer, nur die ersten fünf Kurztexte gesehen). LVwG (§ 35 100 Treffer): nur Kurztexte gesehen, nichts übernommen.

* **VwGH Ra 2024/01/0289** (`ECLI:AT:VWGH:2024:RA2024010289.L04`): »Eine rechtmäßig ausgesprochene Festnahme rechtfertigt somit noch nicht eine andauernde Freiheitsentziehung«. Einordnung: Festnahme und Anhaltung werden getrennt geprüft (`festnahmeErlaubt`, `anhaltung`); Bekämpfung bei den Verwaltungsgerichten.
* **VwGH Ra 2015/03/0076** (`ECLI:AT:VWGH:2017:RA2015030076.L01`): »Dabei handelt es sich um eine Maximalfrist und ist die Behörde verpflichtet, die Anhaltedauer so kurz wie möglich zu halten«. Einordnung: die 24 Stunden sind eine Grenze, kein Anspruch.
* **VwGH Ra 2015/03/0076** (`ECLI:AT:VWGH:2017:RA2015030076.L02`): »eine mehrstündige Verzögerung bedarf einer besonderen Rechtfertigung«. Einordnung: zur unverzüglichen Vernehmung.
* **VwGH Ra 2025/01/0061** (`ECLI:AT:VWGH:2026:RA2025010061.L03`): »Die Pflicht zur schriftlichen Rechtsbelehrung gegenüber den Beschuldigten gemäß § 36a VStG trifft erst die Behörde«. Einordnung: `schriftlicheBelehrungPflicht`; die Organe unterrichten mindestens mündlich (Art 4 Abs 6 PersFrBVG).
* **OGH RS0082118** (`ECLI:AT:OGH0002:1986:RS0082118`): »Ein Betreten auf frischer Tat liegt nicht nur dann vor, wenn das einschreitende Organ das Vorliegen einer strafbaren Handlung mit voller Verläßlichkeit festzustellen in der Lage ist, sondern schon dann, wenn es vertretbar erscheint, die Tat als strafbar zu beurteilen.« Einordnung: Maßstab der Wertung frischeTat.
* **OGH RS0113545** (`ECLI:AT:OGH0002:2000:RS0113545`): »Die Festnahme einer Person durch ein Organ des öffentlichen Sicherheitsdienstes setzt deren Betretung auf frischer Tat voraus.« Einordnung: `festnahme_braucht_frische_tat`.
* **OGH RS0113546** (`ECLI:AT:OGH0002:2000:RS0113546`): »oder die Festnahme ohne vorherige Abmahnung nach § 35 Z 3 VStG erfolgte«. Einordnung: die Abmahnung gehört zu Z 3; das Modell führt sie in der Eingabe „trotz Abmahnung“.

## Verhältnis zu Art 4 PersFrBVG

Die 24 Stunden des § 36 Abs 1 Satz 4 sind die des Art 4 Abs 5 PersFrBVG; das Modell rechnet sie mit derselben Frist
(`PersFrBVG.Festnahme.anhaltungVerwaltungsuebertretung`). Art 4 Abs 6 (Unterrichtung) und Abs 7 (Verständigung auf Verlangen) stehen neben
§ 36 Abs 3 und § 36a.

## Befunde

* **Befund:** Die Festnahme braucht eine Betretung auf frischer Tat und einen der drei Gründe (unbekannt und nicht feststellbar, Fluchtverdacht,
  Fortsetzen trotz Abmahnung); der Verdacht allein genügt nicht.
* **Befund:** Nach 24 Stunden ist die Anhaltung jedenfalls zu lang; fällt der Grund vorher weg, ist sofort freizulassen; die Übergabe an die
  Behörde darf nicht aufgeschoben werden (`anhaltung`, `uebergabe_ohne_aufschub`).
* **Befund:** Besuche stehen nach § 36 Abs 4 und § 53c Abs 4 unter Bedingungen (Amtsstunden, Sicherheit, Dienstbetrieb); wegen der Rolle
  allein wird niemand abgewiesen (`besuch_nach_bedingungen`).

## Spannungen

### Schriftliche Belehrung erst bei der Behörde
**Art:** Höchstgericht

**Wortlaut:** § 36a Satz 1 VStG: „Der Beschuldigte ist sogleich oder unmittelbar nach seiner Festnahme schriftlich in einer für ihn verständlichen Sprache über die Gründe seiner Festnahme und die gegen ihn erhobenen Anschuldigungen, über sein Recht auf Akteneinsicht, über sonstige wesentliche Rechte im Verfahren (§ 33 Abs. 2, § 36 Abs. 1 letzter Satz, Abs. 3 erster und zweiter Satz) und darüber zu informieren, dass er berechtigt ist, Zugang zu dringender medizinischer Versorgung zu erhalten.“ (`NOR40205667`)

**Rechtsprechung:** VwGH Ra 2025/01/0061 (`ECLI:AT:VWGH:2026:RA2025010061.L03`): »Die Pflicht zur schriftlichen Rechtsbelehrung gegenüber den Beschuldigten gemäß § 36a VStG trifft erst die Behörde«

**Modell:** `schriftlicheBelehrungPflicht` verlangt die schriftliche Belehrung erst von der handelnden Behörde nach ihrer ersten Verfolgungshandlung; die Organe unterrichten mindestens mündlich.

## Annahmen

* Die Wertungen (frische Tat, Fluchtverdacht, Unbekanntheit) beurteilt der Aufrufer; „vertretbar“ erscheinend genügt nach der Rechtsprechung.

## Nicht modelliert

* Die besonders geregelten Fälle der Festnahme außerhalb des § 35, § 35 SPG (Identitätsfeststellung), § 36 Abs 2 (Haftbedingungen nach
  § 53c, Paket 2) und das Waffengebrauchsgesetz (siehe `WaffGG.Waffengebrauch`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34b, 35, 36, 36a, 39a VStG, VwGH Ra 2015/03/0076, Ra 2025/01/0061 | `festnahme_braucht_frische_tat`, `drei_haftgruende`, `anhaltung_24_stunden`, `belehrung_erst_bei_der_behoerde`, `besuch_nach_bedingungen`

namespace AustrianLawLean.VStG.Festnahme34b

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.PersFrBVG.Festnahme (Stundenfrist anhaltungVerwaltungsuebertretung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-! ## Identitätsfeststellung (§ 34b) -/

/-- Seit diesem Tag gelten §§ 34b und 39a (§ 69 Abs 20 Z 2). -/
def identitaetAb : Tag := tagNr 2019 1 1

/-- § 34b Satz 1: Organe des öffentlichen Sicherheitsdienstes dürfen die Identität feststellen, wenn die Person auf frischer Tat betreten wird,
    oder unmittelbar danach glaubwürdig beschuldigt wird oder mit Gegenständen betreten wird, die auf ihre Beteiligung hinweisen.
    `andereErmaechtigung`: ein anderes Gesetz (etwa das SPG) erlaubt die Feststellung. `none` vor 2019.
    * @key 10005770/p34b/t1/satz1
    * @nicht-modelliert 10005770/p34b/t1/satz2: Verweis auf § 35 Abs 2 und 3 SPG, dort geregelt -/
def identitaetsfeststellungErlaubt (tag : Tag) (organOeffSicherheit : Bool)
    (frischeTat unmittelbarDanach beschuldigtGlaubwuerdig mitGegenstaenden andereErmaechtigung : Wertung) : Option Wertung :=
  if tag < identitaetAb then none
  else some (oder andereErmaechtigung
    (if organOeffSicherheit then oder frischeTat (und unmittelbarDanach (oder beschuldigtGlaubwuerdig mitGegenstaenden)) else .nein))

/-- **§ 34b:** Unmittelbar danach genügt nur mit Beschuldigung oder Gegenständen; ein bloßer Verdacht Tage später nicht; ein anderes
    Gesetz kann es dennoch erlauben. -/
theorem identitaet_unmittelbar_danach :
    identitaetsfeststellungErlaubt (tagNr 2026 1 1) true .nein .ja .ja .nein .nein = some .ja ∧
    identitaetsfeststellungErlaubt (tagNr 2026 1 1) true .nein .ja .nein .nein .nein = some .nein ∧
    identitaetsfeststellungErlaubt (tagNr 2026 1 1) true .nein .nein .ja .ja .nein = some .nein ∧
    identitaetsfeststellungErlaubt (tagNr 2026 1 1) false .ja .ja .ja .ja .nein = some .nein ∧
    identitaetsfeststellungErlaubt (tagNr 2026 1 1) false .nein .nein .nein .nein .ja = some .ja ∧
    identitaetsfeststellungErlaubt (tagNr 2019 1 1) true .ja .nein .nein .nein .nein = some .ja ∧
    identitaetsfeststellungErlaubt (tagNr 2018 12 31) true .ja .nein .nein .nein .nein = none := by decide

/-! ## Festnahme (§ 35) -/

/-- Die Lage bei der Betretung. -/
structure Betretung where
  /-- Organ des öffentlichen Sicherheitsdienstes. -/
  organOeffSicherheit : Bool
  /-- Auf frischer Tat betreten (vertretbar angenommen). -/
  frischeTat : Wertung
  /-- Zum Zweck der Vorführung vor die Behörde. -/
  zweckVorfuehrung : Wertung
  /-- Z 1: dem Organ unbekannt. -/
  unbekannt : Wertung
  /-- Z 1: weist sich nicht aus. -/
  keinAusweis : Wertung
  /-- Z 1: Identität auch sonst nicht sofort feststellbar. -/
  nichtFeststellbar : Wertung
  /-- Z 2: begründeter Verdacht, sich der Strafverfolgung zu entziehen. -/
  fluchtverdacht : Wertung
  /-- Z 3: verharrt trotz Abmahnung oder sucht die Handlung zu wiederholen. -/
  trotzAbmahnung : Wertung
  /-- Ein gesetzlich besonders geregelter Fall erlaubt die Festnahme („außer den gesetzlich besonders geregelten Fällen“). -/
  besondererFall : Wertung
  deriving DecidableEq, Repr

/-- § 35 Z 1: unbekannt, ohne Ausweis und auch sonst nicht sofort feststellbar (alle drei).
    * @key 10005770/p35/z1 -/
def haftgrund1 (b : Betretung) : Wertung := und b.unbekannt (und b.keinAusweis b.nichtFeststellbar)

/-- § 35: ein Haftgrund der Z 1, 2 oder 3.
    * @key 10005770/p35/z2
    * @key 10005770/p35/z3 -/
def haftgrund (b : Betretung) : Wertung := oder (haftgrund1 b) (oder b.fluchtverdacht b.trotzAbmahnung)

/-- § 35: Dürfen die Organe festnehmen? Ein gesetzlich besonders geregelter Fall (`besondererFall`) erlaubt es auch ohne § 35.
    * @key 10005770/p35/t1/satz1 -/
def festnahmeErlaubt (b : Betretung) : Wertung :=
  oder b.besondererFall (if b.organOeffSicherheit then und b.frischeTat (und b.zweckVorfuehrung (haftgrund b)) else .nein)

/-- **§ 35:** Ohne Betretung auf frischer Tat und ohne besonders geregelten Fall ist die Festnahme nicht erlaubt, gleich welcher Haftgrund
    vorliegt. -/
theorem festnahme_braucht_frische_tat (b : Betretung) (h : b.frischeTat = .nein) (hb : b.besondererFall = .nein) :
    festnahmeErlaubt b = .nein := by
  unfold festnahmeErlaubt
  rw [h, hb]
  split <;> cases und b.zweckVorfuehrung (haftgrund b) <;> rfl

/-- **§ 35 Z 1 bis 3:** Jeder der drei Gründe genügt; bei Z 1 müssen alle drei Merkmale zusammenkommen; ein besonderer Fall trägt für sich. -/
theorem drei_haftgruende :
    festnahmeErlaubt ⟨true, .ja, .ja, .ja, .ja, .ja, .nein, .nein, .nein⟩ = .ja ∧
    festnahmeErlaubt ⟨true, .ja, .ja, .ja, .nein, .ja, .nein, .nein, .nein⟩ = .nein ∧
    festnahmeErlaubt ⟨true, .ja, .ja, .nein, .nein, .nein, .ja, .nein, .nein⟩ = .ja ∧
    festnahmeErlaubt ⟨true, .ja, .ja, .nein, .nein, .nein, .nein, .ja, .nein⟩ = .ja ∧
    festnahmeErlaubt ⟨true, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧
    festnahmeErlaubt ⟨true, .ja, .nein, .nein, .nein, .nein, .ja, .nein, .nein⟩ = .nein ∧
    festnahmeErlaubt ⟨false, .ja, .ja, .nein, .nein, .nein, .ja, .nein, .nein⟩ = .nein ∧
    festnahmeErlaubt ⟨false, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .ja⟩ = .ja ∧
    festnahmeErlaubt ⟨true, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .offen⟩ = .offen := by decide

/-! ## Nach der Festnahme (§ 36) -/

/-- Was mit dem Festgenommenen zu geschehen hat. -/
inductive Anhalten where
  /-- Unverzüglich der nächsten sachlich zuständigen Behörde übergeben. -/
  | uebergeben
  /-- Freizulassen: der Grund der Festnahme ist vorher weggefallen. -/
  | freilassen
  /-- Die Übergabe wird ohne Grund aufgeschoben: entgegen „unverzüglich“. -/
  | verzoegert
  /-- Die 24 Stunden sind überschritten: die Anhaltung ist unzulässig. -/
  | zuLang
  /-- Ob der Grund weggefallen ist oder ob aufgeschoben wird, ist offen, oder die Zeiten passen nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 36 Abs 1 Satz 1 und 4: `beginn` und `jetzt` in Minuten; `aufschubOhneGrund`: die Übergabe wird aufgeschoben, obwohl sie möglich wäre.
    Die 24 Stunden gelten immer.
    * @key 10005770/p36/abs1/satz1
    * @key 10005770/p36/abs1/satz4 -/
def anhaltung (beginn jetzt : Nat) (grundWeggefallen aufschubOhneGrund : Wertung) : Anhalten :=
  if jetzt < beginn then .offen
  else if anhaltungVerwaltungsuebertretung.haeltMin beginn jetzt then
    match grundWeggefallen with
    | .ja => .freilassen
    | .nein => match aufschubOhneGrund with
      | .nein => .uebergeben
      | .ja => .verzoegert
      | .offen => .offen
    | .offen => .offen
  else .zuLang

/-- **§ 36 Abs 1 Satz 4:** Genau 24 Stunden sind noch zulässig, eine Minute länger nicht, auch wenn der Grund noch besteht. -/
theorem anhaltung_24_stunden (b : Nat) :
    anhaltung b (b + 1440) .nein .nein = .uebergeben ∧ anhaltung b (b + 1441) .nein .nein = .zuLang ∧
    anhaltung b (b + 60) .ja .nein = .freilassen := by
  unfold anhaltung
  refine ⟨?_, ?_, ?_⟩ <;> simp [Stundenfrist.haeltMin, anhaltungVerwaltungsuebertretung]

/-- **§ 36 Abs 1 Satz 1:** „unverzüglich“: Ein Aufschub ohne Grund ist auch innerhalb der 24 Stunden nicht gedeckt. -/
theorem uebergabe_ohne_aufschub :
    anhaltung 0 60 .nein .ja = .verzoegert ∧ anhaltung 0 60 .nein .offen = .offen ∧ anhaltung 100 40 .nein .nein = .offen ∧
    anhaltung 0 60 .ja .ja = .freilassen ∧ anhaltung 100 100 .nein .nein = .uebergeben := by decide

/-- § 36 Abs 1 Satz 2 und 3: Die Behörde vernimmt unverzüglich. Hat der Angehaltene einen Verteidiger beansprucht, wird bis zu dessen
    Eintreffen aufgeschoben, außer eine sofortige Vernehmung ist aus besonderen Gründen unbedingt erforderlich (dann schriftlich festzuhalten).
    Ergebnis: Soll jetzt vernommen werden?
    * @key 10005770/p36/abs1/satz2
    * @key 10005770/p36/abs1/satz3 -/
def vernehmungJetzt (verteidigerBeansprucht verteidigerDa : Bool) (sofortErforderlich : Wertung) : Wertung :=
  if verteidigerBeansprucht && !verteidigerDa then sofortErforderlich else .ja

/-- **§ 36 Abs 1:** Ohne Verteidiger-Wunsch sofort; mit Wunsch nur bei unbedingter Erforderlichkeit. -/
theorem vernehmung_warten :
    vernehmungJetzt false false .nein = .ja ∧ vernehmungJetzt true false .nein = .nein ∧ vernehmungJetzt true false .ja = .ja ∧
    vernehmungJetzt true true .nein = .ja := by decide

/-- Wen der Festgenommene verständigen oder sehen darf. -/
inductive Person where
  /-- Angehöriger (§ 36a AVG). -/
  | angehoeriger
  /-- Sonstige Person seines Vertrauens. -/
  | vertrauensperson
  | verteidiger
  /-- Konsularische Vertretung des Heimatstaates. -/
  | konsulat
  | sonstige
  deriving DecidableEq, Repr

/-- § 36 Abs 3 Satz 1 und 2: Ist die Verständigung zu gestatten? `auslaender`: nicht österreichischer Staatsbürger.
    * @key 10005770/p36/abs3/satz1
    * @key 10005770/p36/abs3/satz2 -/
def verstaendigungGestattet (auslaender : Bool) : Person → Bool
  | .angehoeriger | .vertrauensperson | .verteidiger => true
  | .konsulat => auslaender
  | .sonstige => false

/-- Wer die Verständigung vornimmt (§ 36 Abs 3 Satz 3). -/
inductive Verstaendiger where
  | festgenommener
  | behoerde
  | offen
  deriving DecidableEq, Repr

/-- § 36 Abs 3 Satz 3: Bestehen Bedenken gegen die Verständigung durch den Festgenommenen selbst, verständigt die Behörde.
    * @key 10005770/p36/abs3/satz3 -/
def werVerstaendigt (bedenken : Wertung) : Verstaendiger :=
  match bedenken with
  | .ja => .behoerde
  | .nein => .festgenommener
  | .offen => .offen

/-- § 36 Abs 4 mit § 53c Abs 4 und 5: Darf besucht werden? `auslaender`: nicht österreichischer Staatsbürger; `bedingungen`: die
    Voraussetzungen des § 53c Abs 4 (Amtsstunden, Überwachung ohne Gefahr für Sicherheit, Ordnung und Dienstbetrieb) sind erfüllt. Der
    Verkehr mit dem Verteidiger und, bei Ausländern, mit dem Konsulat darf nicht beschränkt werden (§ 53c Abs 5).
    * @key 10005770/p36/abs4/satz1
    * @key 10005770/p36/abs4/satz2
    * @nicht-modelliert 10005770/p36/abs2: Verweis auf § 53c Abs 1 und 2 (Paket 2) und Beleuchtung ohne Rechenregel -/
def besuchErlaubt (p : Person) (auslaender : Bool) (bedingungen : Wertung) : Wertung :=
  match p with
  | .verteidiger => .ja
  | .konsulat => if auslaender then .ja else bedingungen
  | _ => bedingungen

/-- **§ 36 Abs 4 und § 53c Abs 4 und 5:** Verteidiger und, bei Ausländern, Konsulat unbeschränkt; alle anderen nach den Bedingungen, auch die
    Vertrauensperson und sonstige Personen. -/
theorem besuch_nach_bedingungen :
    besuchErlaubt .vertrauensperson false .ja = .ja ∧ besuchErlaubt .vertrauensperson false .nein = .nein ∧
    besuchErlaubt .sonstige false .offen = .offen ∧ besuchErlaubt .angehoeriger false .nein = .nein ∧
    besuchErlaubt .verteidiger false .nein = .ja ∧ besuchErlaubt .konsulat true .nein = .ja ∧
    besuchErlaubt .konsulat false .nein = .nein := by decide

/-- **§ 36 Abs 3:** Verständigt werden dürfen Angehörige, Vertrauensperson und Verteidiger immer, das Konsulat nur bei Ausländern, sonstige
    Personen nicht nach Abs 3; bei Bedenken verständigt die Behörde. -/
theorem verstaendigung_nach_abs3 :
    verstaendigungGestattet false .vertrauensperson = true ∧ verstaendigungGestattet false .angehoeriger = true ∧
    verstaendigungGestattet false .verteidiger = true ∧ verstaendigungGestattet false .konsulat = false ∧
    verstaendigungGestattet true .konsulat = true ∧ verstaendigungGestattet false .sonstige = false ∧
    werVerstaendigt .ja = .behoerde ∧ werVerstaendigt .nein = .festgenommener ∧ werVerstaendigt .offen = .offen := by decide

/-! ## Rechtsbelehrung (§ 36a) -/

/-- Die Inhalte, über die der Festgenommene zu informieren ist. -/
structure Belehrungsinhalt where
  gruende : Bool
  anschuldigungen : Bool
  akteneinsicht : Bool
  /-- Die wesentlichen Rechte nach § 33 Abs 2 und § 36 Abs 1 letzter Satz, Abs 3 erster und zweiter Satz. -/
  wesentlicheRechte : Bool
  medizinischeVersorgung : Bool
  deriving DecidableEq, Repr

/-- § 36a Satz 1: Ist der Inhalt vollständig?
    * @key 10005770/p36a/t1/satz1 -/
def inhaltVollstaendig (i : Belehrungsinhalt) : Bool :=
  i.gruende && i.anschuldigungen && i.akteneinsicht && i.wesentlicheRechte && i.medizinischeVersorgung

/-- Wie belehrt wurde. -/
structure Belehrung where
  inhalt : Belehrungsinhalt
  /-- Schriftlich in einer verständlichen Sprache verfügbar. -/
  schriftlichVerstaendlichVerfuegbar : Bool
  schriftlich : Bool
  muendlichMitDolmetscher : Bool
  uebersetzungNachgereicht : Bool
  /-- Der Umstand der Belehrung ist schriftlich festgehalten. -/
  festgehalten : Bool
  deriving DecidableEq, Repr

/-- § 36a Satz 1 bis 3: Die Belehrung ist vollständig: schriftlich in verständlicher Sprache, ersatzweise mündlich mit Dolmetscher samt
    Nachreichen der Übersetzung; festgehalten.
    * @key 10005770/p36a/t1/satz2
    * @key 10005770/p36a/t1/satz3 -/
def belehrungOrdnungsgemaess (b : Belehrung) : Bool :=
  inhaltVollstaendig b.inhalt && b.festgehalten &&
    (if b.schriftlichVerstaendlichVerfuegbar then b.schriftlich else b.muendlichMitDolmetscher && b.uebersetzungNachgereicht)

/-- Wann die schriftliche Belehrung fällig ist (nach VwGH Ra 2025/01/0061): bei der Behörde, nachdem sie die erste Verfolgungshandlung gesetzt
    hat, nicht schon bei den Organen. -/
def schriftlicheBelehrungPflicht (handelndeBehoerde nachVerfolgungshandlung : Bool) : Bool := handelndeBehoerde && nachVerfolgungshandlung

/-- **§ 36a, VwGH Ra 2025/01/0061:** Organe schulden nach der Festnahme die schriftliche Belehrung noch nicht. -/
theorem belehrung_erst_bei_der_behoerde :
    schriftlicheBelehrungPflicht false true = false ∧ schriftlicheBelehrungPflicht true false = false ∧ schriftlicheBelehrungPflicht true true = true := by
  decide

/-- **§ 36a Satz 2:** Ohne verfügbaren Schrifttext genügt die mündliche Belehrung mit Dolmetscher nur samt nachgereichter Übersetzung. -/
theorem dolmetscher_und_nachreichung :
    belehrungOrdnungsgemaess ⟨⟨true, true, true, true, true⟩, false, false, true, true, true⟩ = true ∧
    belehrungOrdnungsgemaess ⟨⟨true, true, true, true, true⟩, false, false, true, false, true⟩ = false ∧
    belehrungOrdnungsgemaess ⟨⟨true, true, true, true, false⟩, true, true, false, false, true⟩ = false ∧
    belehrungOrdnungsgemaess ⟨⟨true, true, true, true, true⟩, true, true, false, false, false⟩ = false := by decide

/-! ## Zwangsgewalt (§ 39a) -/

/-- Wofür Zwang angewendet wird. -/
inductive Befugnis where
  | identitaet34b
  | festnahme35
  | sicherstellung37a3
  | sicherstellung39_2
  | andere
  deriving DecidableEq, Repr

/-- § 39a: Die Organe dürfen verhältnismäßigen und angemessenen Zwang zur Durchsetzung der genannten Befugnisse anwenden. Für andere
    Befugnisse oder Personen sagt § 39a nichts (`offen`).
    * @key 10005770/p39a/t1/satz1
    * @key 10005770/p39a/t1/satz2
    * @nicht-modelliert 10005770/p39a/t1/satz3: Verweis auf das Waffengebrauchsgesetz 1969, siehe `WaffGG.Waffengebrauch` -/
def zwangErlaubt (organOeffSicherheit : Bool) (b : Befugnis) (verhaeltnismaessig angemessen menschenwuerdeSchonung : Wertung) : Wertung :=
  if organOeffSicherheit && b != .andere then und verhaeltnismaessig (und angemessen menschenwuerdeSchonung) else .offen

/-- **§ 39a:** Für keine der aufgezählten Befugnisse trägt § 39a unverhältnismäßigen Zwang, auch bei sonst angemessenem und schonendem. -/
theorem unverhaeltnismaessiger_zwang_nie (b : Befugnis) (a s : Wertung) : zwangErlaubt true b .nein a s ≠ .ja := by
  cases b <;> cases a <;> cases s <;> decide

/-- **§ 39a:** Außerhalb der vier Befugnisse und für andere Personen sagt § 39a nichts. -/
theorem zwang_ausserhalb_offen :
    zwangErlaubt true .festnahme35 .ja .ja .ja = .ja ∧ zwangErlaubt true .andere .ja .ja .ja = .offen ∧
    zwangErlaubt false .festnahme35 .ja .ja .ja = .offen ∧ zwangErlaubt true .identitaet34b .nein .ja .ja = .nein := by decide

/-- **§ 39a:** Verhältnismäßigkeit, Angemessenheit und Schonung müssen alle vorliegen. -/
theorem zwang_alle_drei :
    zwangErlaubt true .festnahme35 .ja .nein .ja = .nein ∧ zwangErlaubt true .festnahme35 .ja .ja .nein = .nein := by decide

end AustrianLawLean.VStG.Festnahme34b
