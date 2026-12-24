import AustrianLawLean.IO.Sanierung
import AustrianLawLean.IO.Unternehmensfortfuehrung

/-!
# Sanierungsverfahren oder Konkursverfahren? (§§ 166 bis 168, 180, 180a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 166 (`NOR40118000`), § 167 (`NOR40118001`), § 168 (`NOR40118002`), § 180 (`NOR40118042`), § 180a (`NOR40118043`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Eigenverwaltung (§§ 169 ff) in `IO.Eigenverwaltung`, Verwertung des Unternehmens (§§ 114b, 114c) in `IO.Unternehmensfortfuehrung`, zulässiger Sanierungsplan (§ 141) in `IO.Sanierung`, Auflösung einer GmbH (§ 84 GmbHG) in `GmbHG.Aufloesung84`.

* **§ 166:** Ein Sanierungsverfahren gibt es für Unternehmer, juristische Personen, Personengesellschaften und Verlassenschaften, nicht für Privatpersonen.
* **§ 167:** Es heißt so, wenn der Schuldner selbst die Eröffnung beantragt und einen zulässigen Sanierungsplan mitbringt. Scheitert der Plan oder reicht die Masse nicht, wird daraus ein Konkursverfahren.
* **§ 168:** Die Tagsatzung über den Plan findet „in der Regel“ nach 60 bis 90 Tagen statt. Vorher wird das Unternehmen nicht verwertet.
* **§ 180:** Sonst heißt das Verfahren Konkursverfahren.
* **§ 180a:** Bis 50 000 Euro kann in einer einzigen Tagsatzung alles erledigt werden.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm zur IO: Justiz § 167 3, §§ 166, 168, 180, 180a je 0; VwGH § 180 2, sonst je 0; VfGH § 167 2 (G 28/2022, die Bestimmung war dort nicht anzuwenden), sonst je 0. Dazu Suche in den Entscheidungstexten. Im Volltext gelesen: 8 Ob 9/22i, 8 Ob 133/17t, 2 Ob 186/24b, 17 Ob 9/24h, OLG Wien 6 R 223/26x, OLG Graz 4 R 6/25x; vom VwGH nur der Rechtssatz.

* **OGH 8 Ob 9/22i, RS0133941, RS0133942, RS0133943** (2022): Das Gericht kann eine falsche Bezeichnung auch dann berichtigen, wenn es das Recht falsch verstanden hat. Lehnt es die Berichtigung ab, ist ein Rekurs möglich. Wird aus dem Sanierungsverfahren ein Konkursverfahren, ist die GmbH aufgelöst.
* **OGH 8 Ob 133/17t** (2017): Beim Umbenennen bleibt dem Gericht »kein Entscheidungsspielraum«. Wurde die Abstimmung zu Unrecht abgebrochen, durfte auch nicht umbenannt werden.
* **OLG Wien 6 R 223/26x** (2026): Der mitgebrachte Plan muss alle Forderungen erfassen, »nicht nur die Forderung des antragstellenden Gläubigers«.
* **OLG Graz 4 R 6/25x** (2025): Auch eine Aktiengesellschaft wird erst durch das Konkursverfahren aufgelöst, dazu gehört die spätere Umbenennung.
* **OGH 2 Ob 186/24b, 17 Ob 9/24h** (2024 und 2025): Eine Verlassenschaft ist in der IO keine juristische Person; § 166 nennt beide getrennt.
* **VwGH Ro 2022/11/0017** (2024): Kommt es zu keinem Plan, wird die Masse nach § 180 Abs 2 verwertet und verteilt.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP 29 f, 33 f. Zu § 168: ‚Selbstverständlich bleibt mit Zustimmung des Schuldners eine Verwertung trotz des Verwertungsverbots möglich.‘

## Befunde

* **Den Namen Sanierungsverfahren gibt es nur auf eigenen Antrag** (`io_verfahren_bezeichnung`): Beantragt nur ein Gläubiger die Insolvenz, ist es ein Konkursverfahren.
* **Scheitert der Plan, muss das Gericht umbenennen** (`io_verfahren_aenderung`). Das hat Folgen, die der Satz nicht rechnet: Das Gericht muss die Eigenverwaltung entziehen (§ 170 Abs 1 Z 2; `IO.Eigenverwaltung.entziehen`), wirksam mit dem Tag nach der Bekanntmachung, und eine GmbH ist aufgelöst (8 Ob 9/22i).
* **Ein Plan ist auch im Konkursverfahren noch möglich;** § 180 Abs 2 setzt das voraus.

## Auslegung

* **60 bis 90 Tage** (§ 168 Abs 1): eine Vorgabe an das Gericht mit dem Zusatz „in der Regel“. Das Modell sagt nur, ob der Termin im üblichen Rahmen liegt. Es prüft beide möglichen Anfangstage, den Tag der Bekanntmachung und den Tag danach.
* **90 Tage Schonfrist** (§ 168 Abs 2): Das Modell zählt wie `IO.Unternehmensfortfuehrung.verwertungGesperrt`. Am Tag, an dem beide Zählungen auseinandergehen, ist die Antwort `offen`.
* **Geringfügiger Konkurs bei Privatpersonen** (§ 180a): Die Stelle spricht von der „Konkursmasse“. Ob sie über § 181 auch im Schuldenregulierungsverfahren gilt, ist nicht gesagt; Antwort `offen`.
* **Reicht die Masse nicht** (§ 167 Abs 3 Z 1): Der Verwalter muss es angezeigt haben; dass es so ist, genügt nicht.

## Zeitlicher Bereich

* §§ 166 bis 168, 180 und 180a gelten für Verfahren, die nach dem 30. Juni 2010 eröffnet oder wieder aufgenommen wurden (§ 273 Abs 1, `NOR40118062`). Die Funktion `geltendesRecht` prüft das, die übrigen kennen den Stichtag nicht.

## Nicht modelliert

* Bekanntmachung der Umbenennung (§ 167 Abs 4), Ablauf der gemeinsamen Tagsatzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 166, 167, 168, 180, 180a IO (Sanierungsverfahren, Konkursverfahren, Bezeichnung, Tagsatzung, Schonfrist, geringfügiger Konkurs), OGH 8 Ob 9/22i, 8 Ob 133/17t | `io_verfahren_stichtag`, `io_verfahren_anwendbar`, `io_verfahren_bezeichnung`, `io_verfahren_aenderung`, `io_verfahren_aenderung_wie_sanierung`, `io_verfahren_rekurs`, `io_verfahren_tagsatzung`, `io_verfahren_schonfrist`, `io_verfahren_geringfuegig`

namespace AustrianLawLean.IO.Sanierungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Sanierung (istSanierungsverfahren aufKonkursAbzuaendern)
open AustrianLawLean.IO.Unternehmensfortfuehrung (beideTage)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-- § 273 Abs 1: Gilt für dieses Verfahren der Dritte bis Fünfte Teil in der heutigen Form? `eroeffnet`: Tag der Eröffnung oder Wiederaufnahme. -/
def geltendesRecht (eroeffnet : Datum) : Bool := Datum.lt ⟨2010, 6, 30⟩ eroeffnet

/-- Beide Grenztage. -/
theorem io_verfahren_stichtag : geltendesRecht ⟨2010, 6, 30⟩ = false ∧ geltendesRecht ⟨2010, 7, 1⟩ = true := by
  decide

/-! ## Für wen und unter welchem Namen (§§ 166, 167 Abs 1, § 180 Abs 1) -/

/-- Wer insolvent ist. -/
inductive Schuldnerart where
  /-- Ein Mensch. `unternehmen`: Er betreibt ein Unternehmen. -/
  | mensch (unternehmen : Bool)
  /-- GmbH, AG, Verein und andere juristische Personen. -/
  | juristischePerson
  /-- OG, KG. -/
  | personengesellschaft
  /-- Der Nachlass eines Verstorbenen. -/
  | verlassenschaft
  deriving DecidableEq, Repr

/-- § 166: Kommt für ihn ein Sanierungsverfahren in Frage?
    * @key p166/t1 -/
def anwendbar : Schuldnerart → Ausgang
  | .mensch unternehmen => befugnis (Wertung.ofBool unternehmen)
  | .juristischePerson | .personengesellschaft | .verlassenschaft => .besteht

/-- Nur die Privatperson fällt heraus; für sie gibt es das Schuldenregulierungsverfahren. -/
theorem io_verfahren_anwendbar : anwendbar (.mensch true) = .besteht ∧ anwendbar (.mensch false) = .ausgeschlossen ∧ anwendbar .juristischePerson = .besteht ∧ anwendbar .personengesellschaft = .besteht ∧ anwendbar .verlassenschaft = .besteht := by
  decide

/-- Name des Insolvenzverfahrens. -/
inductive Bezeichnung where
  /-- Sanierungsverfahren. -/
  | sanierungsverfahren
  /-- Konkursverfahren. -/
  | konkursverfahren
  /-- Verfahren für Privatpersonen (§§ 181 ff). -/
  | schuldenregulierungsverfahren
  deriving DecidableEq, Repr

/-- §§ 167 Abs 1, 180 Abs 1: Wie heißt das Verfahren bei der Eröffnung? `eroeffnungBeantragt`: Der Schuldner selbst beantragt sie. `planBeantragt`, `planZulaessig`: Er beantragt zugleich die Annahme eines Sanierungsplans, legt ihn bei und der Plan ist zulässig. `zurueckgewiesen`: Das Gericht weist den Antrag auf den Plan zugleich mit der Eröffnung zurück.
    * @key p167/abs1/satz1
    * @key p167/abs1/z1
    * @key p167/abs1/z2
    * @key p180/abs1
    * @nicht-modelliert p167/abs2: Drohende Zahlungsunfähigkeit; siehe `IO.Sanierung.sanierungsverfahrenEroeffenbar`.
    * @nicht-modelliert p180/abs2: Verwertung und Verteilung der Masse. -/
def bezeichnung (s : Schuldnerart) (eroeffnungBeantragt planBeantragt planZulaessig zurueckgewiesen : Bool) : Bezeichnung :=
  if anwendbar s ≠ .besteht then .schuldenregulierungsverfahren
  else if istSanierungsverfahren eroeffnungBeantragt planBeantragt planZulaessig zurueckgewiesen then .sanierungsverfahren
  else .konkursverfahren

/-- Der eigene Antrag und der zulässige Plan gehören zusammen. -/
theorem io_verfahren_bezeichnung :
    let b := bezeichnung .juristischePerson
    b true true true false = .sanierungsverfahren ∧ b false true true false = .konkursverfahren ∧ b true false true false = .konkursverfahren ∧ b true true false false = .konkursverfahren ∧ b true true true true = .konkursverfahren ∧ bezeichnung (.mensch false) true true true false = .schuldenregulierungsverfahren ∧ bezeichnung (.mensch true) true true true false = .sanierungsverfahren := by
  decide

/-! ## Wechsel zum Konkursverfahren (§ 167 Abs 3 und 4) -/

/-- Was im Sanierungsverfahren passiert ist. -/
inductive Ereignis where
  /-- Z 1: Die Masse reicht für die Masseforderungen nicht. `angezeigt`: Der Verwalter hat es dem Gericht angezeigt. -/
  | masseReichtNicht (angezeigt : Bool)
  /-- Z 2: Der Schuldner zieht den Antrag auf den Plan zurück. -/
  | planZurueckgezogen
  /-- Z 2: Das Gericht weist den Antrag zurück. -/
  | planZurueckgewiesen
  /-- Z 3: Die Gläubiger lehnen den Plan in der Tagsatzung ab. `erstreckt`: Es wird in einer weiteren Tagsatzung noch einmal abgestimmt. -/
  | planAbgelehnt (erstreckt : Bool)
  /-- Z 4: Das Gericht versagt dem Plan die Bestätigung. -/
  | bestaetigungVersagt
  deriving DecidableEq, Repr

/-- § 167 Abs 3: Muss das Gericht das Verfahren auf Konkursverfahren umbenennen? Es hat dabei keinen Spielraum (8 Ob 133/17t).
    * @key p167/abs3/satz1
    * @key p167/abs3/z1
    * @key p167/abs3/z2
    * @key p167/abs3/z3
    * @key p167/abs3/z4 -/
def umbenennen : Ereignis → Ausgang
  | .masseReichtNicht angezeigt => folgeWenn (Wertung.ofBool angezeigt)
  | .planAbgelehnt erstreckt => folgeWenn (Wertung.ofBool !erstreckt)
  | .planZurueckgezogen | .planZurueckgewiesen | .bestaetigungVersagt => .besteht

/-- Wird die Tagsatzung erstreckt, bleibt der Name. -/
theorem io_verfahren_aenderung : umbenennen (.masseReichtNicht true) = .besteht ∧ umbenennen (.masseReichtNicht false) = .nichtGeregelt ∧ umbenennen .planZurueckgezogen = .besteht ∧ umbenennen .planZurueckgewiesen = .besteht ∧ umbenennen (.planAbgelehnt false) = .besteht ∧ umbenennen (.planAbgelehnt true) = .nichtGeregelt ∧ umbenennen .bestaetigungVersagt = .besteht := by
  decide

/-- `IO.Sanierung.aufKonkursAbzuaendern` gibt für dieselben Fälle dieselbe Antwort. -/
theorem io_verfahren_aenderung_wie_sanierung :
    (umbenennen (.masseReichtNicht true) = .besteht ↔ aufKonkursAbzuaendern true false false false = true) ∧ (umbenennen (.planAbgelehnt true) = .besteht ↔ aufKonkursAbzuaendern false false false false = true) ∧ (umbenennen (.planAbgelehnt false) = .besteht ↔ aufKonkursAbzuaendern false false true false = true) := by
  decide

/-- Wogegen sich ein Rekurs richtet. -/
inductive Beschluss167 where
  /-- Die Bezeichnung bei der Eröffnung. -/
  | bezeichnung
  /-- Die spätere Änderung, auch durch eine Berichtigung. -/
  | aenderung
  /-- Das Gericht lehnt eine beantragte Berichtigung ab. -/
  | berichtigungAbgelehnt
  deriving DecidableEq, Repr

/-- § 167 Abs 4 Satz 2 mit RS0133943: Ist ein Rekurs möglich? Statt des Rekurses kann man die Berichtigung beantragen.
    * @key p167/abs4/satz2
    * @nicht-modelliert p167/abs4/satz1: Bekanntmachung. -/
def rekurs : Beschluss167 → Ausgang
  | .bezeichnung | .aenderung => .ausgeschlossen
  | .berichtigungAbgelehnt => .besteht

/-- Zuerst die Berichtigung beantragen, dann gegen die Ablehnung vorgehen. -/
theorem io_verfahren_rekurs : rekurs .bezeichnung = .ausgeschlossen ∧ rekurs .aenderung = .ausgeschlossen ∧ rekurs .berichtigungAbgelehnt = .besteht := by
  decide

/-! ## Tagsatzung und Schonfrist (§ 168) -/

/-- § 168 Abs 1: Liegt die Sanierungsplantagsatzung im üblichen Rahmen von 60 bis 90 Tagen nach der Eröffnung? Ein anderer Termin ist damit nicht verboten.
    * @key p168/abs1/satz1
    * @nicht-modelliert p168/abs1/satz2: Verbindung mit der Prüfungstagsatzung. -/
def terminUeblich (bekanntmachung tagsatzung : Datum) : Wertung := beideTage bekanntmachung fun d => Datum.le (d.plusTage 60) tagsatzung && Datum.le tagsatzung (d.plusTage 90)

/-- Bekanntmachung am 1. März 2027: üblich von 1. Mai bis 30. Mai; am 30. April und am 31. Mai hängt es davon ab, ab wann man zählt. -/
theorem io_verfahren_tagsatzung :
    let t := terminUeblich ⟨2027, 3, 1⟩
    t ⟨2027, 4, 29⟩ = .nein ∧ t ⟨2027, 4, 30⟩ = .offen ∧ t ⟨2027, 5, 1⟩ = .ja ∧ t ⟨2027, 5, 30⟩ = .ja ∧ t ⟨2027, 5, 31⟩ = .offen ∧ t ⟨2027, 6, 1⟩ = .nein := by
  decide +kernel

/-- § 168 Abs 2: Darf das Unternehmen am Tag `tag` verwertet werden? `angenommen`: Tag, an dem die Gläubiger den Vorschlag angenommen haben. `zustimmung`: Der Schuldner stimmt der Verwertung zu (Materialien).
    * @key p168/abs2 -/
def verwertungErlaubt (bekanntmachung tag : Datum) (angenommen : Option Datum) (zustimmung : Bool) : Ausgang :=
  if zustimmung then .besteht
  else befugnis (beideTage bekanntmachung fun d => let ende := d.plusTage 90; Datum.lt ende tag && !angenommen.any fun a => Datum.le a ende)

/-- Bekanntmachung am 1. März 2027: ohne Zustimmung erst ab 1. Juni, und nur, wenn der Plan bis dahin nicht angenommen ist. -/
theorem io_verfahren_schonfrist :
    let v := verwertungErlaubt ⟨2027, 3, 1⟩
    v ⟨2027, 5, 30⟩ none false = .ausgeschlossen ∧ v ⟨2027, 5, 31⟩ none false = .offen ∧ v ⟨2027, 6, 1⟩ none false = .besteht ∧ v ⟨2027, 4, 1⟩ none true = .besteht ∧ v ⟨2027, 7, 1⟩ (some ⟨2027, 5, 30⟩) false = .ausgeschlossen ∧ v ⟨2027, 7, 1⟩ (some ⟨2027, 5, 31⟩) false = .offen ∧ v ⟨2027, 7, 1⟩ (some ⟨2027, 6, 1⟩) false = .besteht := by
  decide +kernel

/-! ## Geringfügiger Konkurs (§ 180a) -/

/-- § 180a: Kann das Gericht in der Prüfungstagsatzung auch alles andere verhandeln lassen? `b`: Name des Verfahrens; im Sanierungsverfahren gilt die Stelle nicht, für Privatpersonen ist es `offen`. `vermoegen`: voraussichtliches Vermögen der Konkursmasse in Cent. `verteilung`: Es soll auch um die Verteilung gehen, dann muss das `zweckmaessig` sein.
    * @key p180a/t1 -/
def zusammenVerhandeln (b : Bezeichnung) (vermoegen : Nat) (verteilung : Bool) (zweckmaessig : Wertung) : Ausgang :=
  let konkurs : Wertung := match b with
    | .konkursverfahren => .ja
    | .sanierungsverfahren => .nein
    | .schuldenregulierungsverfahren => .offen
  folgeWenn (konkurs.und ((Wertung.ofBool (decide (vermoegen ≤ 5000000))).und (if verteilung then zweckmaessig else .ja)))

/-- Genau 50.000 Euro sind noch geringfügig. -/
theorem io_verfahren_geringfuegig :
    let z := zusammenVerhandeln .konkursverfahren
    z 5000000 false .nein = .besteht ∧ z 5000001 false .ja = .nichtGeregelt ∧ z 4000000 true .ja = .besteht ∧ z 4000000 true .nein = .nichtGeregelt ∧ z 4000000 true .offen = .offen ∧ zusammenVerhandeln .sanierungsverfahren 4000000 false .ja = .nichtGeregelt ∧ zusammenVerhandeln .schuldenregulierungsverfahren 4000000 false .ja = .offen ∧ zusammenVerhandeln .schuldenregulierungsverfahren 5000001 false .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.Sanierungsverfahren
