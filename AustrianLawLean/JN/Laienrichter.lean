import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Geltung

/-!
# Fachkundige Laienrichter in Handelssachen (§§ 15 bis 18 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 15 (`NOR40271309`), § 16 (`NOR40243721`), § 17 (`NOR40243722`), § 18 (`NOR40243723`). Die §§ 15 bis 18 gelten in der Fassung der
Zivilverfahrens-Novelle 2022 (BGBl. I Nr. 61/2022) für nach dem 30. April 2022 zu bestellende Laienrichter; § 15 Abs 4 in der Fassung BGBl. I Nr. 50/2025
seit 1. September 2025, davor `NOR40243720`.

Zitate:
* **§ 15 JN:**
  * § 15 Abs 1 Satz 1: „Das Amt eines fachkundigen Laienrichters in Handelssachen ist ein Ehrenamt.“
  * § 15 Abs 1 Satz 2: „Fachkundige Laienrichter führen während der Dauer ihrer Verwendung die Bezeichnung „Kommerzialrat/Kommerzialrätin“.“
  * § 15 Abs 1 Satz 3: „Sie haben nur bei Amtshandlungen, die der Senat außerhalb des Gerichtsgebäudes vornimmt, Anspruch auf Vergütung in gleicher Art wie die Berufsrichter des Gerichtshofs, dem sie angehören.“
  * § 15 Abs 2 Satz 1: „Für jeden Gerichtshof, der in Ausübung der Gerichtsbarkeit in Handelssachen tätig ist, sind fachkundige Laienrichter in ausreichender Anzahl nach Einholung von Vorschlägen der zuständigen Wirtschaftskammer und des Personalsenats des betreffenden Gerichtshofs von der Bundesministerin für Justiz im Einvernehmen mit der Bundesministerin für Digitalisierung und Wirtschaftsstandort zu bestellen.“
  * § 15 Abs 2 Satz 2: „Zu fachkundigen Laienrichtern bei den Gerichtshöfen zweiter Instanz sind tunlichst solche Personen zu bestellen, die schon durch längere Zeit bei den Gerichtshöfen erster Instanz als Laienrichter zufriedenstellend tätig waren.“
  * § 15 Abs 3 Satz 1: „Ein fachkundiger Laienrichter wird für eine Amtszeit von fünf Jahren bestellt; seine Wiederbestellung ist zulässig.“
  * § 15 Abs 3 Satz 2: „Hat ein fachkundiger Laienrichter an einer Tagsatzung zur mündlichen Streitverhandlung teilgenommen, in der auch Beweise aufgenommen worden sind, so verlängert sich seine Amtszeit für dieses Verfahren bis zu dessen Erledigung in dieser Instanz.“
  * § 15 Abs 4 Satz 1: „Die zu fachkundigen Laienrichtern bestellten Personen haben vor ihrer ersten Verwendung als Beisitzer dem Präsidenten des Gerichtshofs, für den sie bestellt worden sind, folgendes Gelöbnis zu leisten: „Ich gelobe, die in der Republik Österreich geltende Rechtsordnung unverbrüchlich zu beachten, die Pflichten meines Amtes gewissenhaft, uneigennützig, unparteiisch und ohne Unterschied der Person zu erfüllen.“ Bei Wiederernennung genügt die Verweisung auf das bereits geleistete Gelöbnis.“
  * § 15 Abs 4 Satz 2: „Ein fachkundiger Laienrichter darf sein Amt erst nach Leistung des Gelöbnisses ausüben.“
  * § 15 Abs 5: „Die Bestimmungen über die Ausgeschlossenheit und Befangenheit von Richtern (§§ 19 ff; § 22 GOG) gelten auch für fachkundige Laienrichter.“
* **§ 16 JN:**
  * § 16 Abs 1 Satz 1: „Zum fachkundigen Laienrichter in Handelssachen können nur Personen bestellt werden, die“
  * § 16 Abs 1 Z 1: „das 24. Lebensjahr vollendet und das 65. Lebensjahr noch nicht vollendet haben und die die Voraussetzungen für das Wahlrecht zum Nationalrat erfüllen,“
  * § 16 Abs 1 Z 2: „zur Übernahme des Amtes bereit sind,“
  * § 16 Abs 1 Z 3: „infolge ihres Berufes über eine genaue Kenntnis des geschäftlichen Verkehrs und der für diesen geltenden Gesetze und Gewohnheiten verfügen und“
  * § 16 Abs 1 Z 4: „von der zuständigen Wirtschaftskammer und dem Personalsenat des betreffenden Gerichtshofs vorgeschlagen werden.“
  * § 16 Abs 2 Satz 1: „Als fachkundige Laienrichter in Handelssachen können vorgeschlagen werden“
  * § 16 Abs 2 lit a: „im Firmenbuch eingetragene Einzelunternehmer,“
  * § 16 Abs 2 lit b: „sonstige Unternehmer im Sinne des § 1 UGB,“
  * § 16 Abs 2 lit c: „unbeschränkt haftende Gesellschafter einer im Firmenbuch eingetragenen Personengesellschaft,“
  * § 16 Abs 2 lit d: „Mitglieder des vertretungsbefugten Organs einer im Firmenbuch eingetragenen juristischen Person,“
  * § 16 Abs 2 lit e: „Personen, die seit mehreren Jahren in leitender Stellung in einem Unternehmen tätig sind .“
* **§ 17 JN:**
  * § 17 Abs 1 Satz 1: „Das Amt als fachkundiger Laienrichter in Handelssachen endet“
  * § 17 Abs 1 Z 1: „mit Ablauf der Amtszeit (§ 15 Abs. 3),“
  * § 17 Abs 1 Z 2: „durch Amtsenthebung oder“
  * § 17 Abs 1 Z 3: „durch Tod.“
  * § 17 Abs 2 Satz 1: „Ein fachkundiger Laienrichter ist seines Amtes zu entheben, wenn er“
  * § 17 Abs 2 Z 1: „eine der gesetzlichen Bestellungsvoraussetzungen verliert,“
  * § 17 Abs 2 Z 2: „auf Grund seiner gesundheitlichen Verfassung seine richterlichen Aufgaben nicht mehr erfüllen kann,“
  * § 17 Abs 2 Z 3: „ohne genügende Entschuldigung die Pflichten seines Amtes wiederholt vernachlässigt,“
  * § 17 Abs 2 Z 4: „ein Verhalten setzt, das dem Ansehen des Amtes eines fachkundigen Laienrichters zuwiderläuft oder“
  * § 17 Abs 2 Z 5: „selbst um seine Amtsenthebung ersucht.“
  * § 17 Abs 3: „Der Verlust der Unternehmereigenschaft, die Löschung der Firma, das Ausscheiden aus dem Unternehmen, in welchem der Laienrichter zur Zeit seiner Bestellung beschäftigt war, sowie das Überschreiten der in § 16 Abs. 1 Z 1 festgelegten Altersgrenze ziehen einen Verlust des Amtes nicht nach sich.“
  * § 17 Abs 4: „Über die Enthebung nach Abs. 2 Z 1 bis 3 und 6 hat das Gericht, das im Sinne des § 90 RStDG, BGBl. Nr. 305/1961, Dienstgericht wäre, in dem nach § 93 Abs. 1 RStDG vorgesehenen Verfahren, und über die Enthebung nach Abs. 2 Z 4 das Gericht, das im Sinne des § 111 RStDG Disziplinargericht wäre, in dem nach §§ 112 bis 120, 122 bis 149, 151, 152 lit. a, 153, 154, 155 Abs. 1, 157, 161 bis 165 RStDG vorgesehenen Verfahren mit der Maßgabe zu entscheiden, dass außer der Enthebung keine Strafe verhängt werden darf.“
  * § 17 Abs 5: „Über die Enthebung nach Abs. 2 Z 5 hat der Präsident desjenigen Gerichtshofs zu entscheiden, für den der fachkundige Laienrichter bestellt worden ist.“
* **§ 18 JN:**
  * § 18 Abs 1 Satz 1: „Wenn die Stelle eines fachkundigen Laienrichters in Handelssachen zur Besetzung gelangen soll, hat der Präsident des Gerichtshofs die zuständige Wirtschaftskammer zur Erstattung eines Vorschlags aufzufordern.“
  * § 18 Abs 1 Satz 2: „Sind mehrere Stellen zu besetzen, so hat die Aufforderung die Anzahl der zu besetzenden Stellen zu enthalten.“
  * § 18 Abs 2 Satz 1: „Zuständige Wirtschaftskammer ist für die Gerichtshöfe erster Instanz diejenige Landeskammer, in deren Wirkungsbereich der Sprengel des jeweiligen Gerichtshofs fällt.“
  * § 18 Abs 2 Satz 2: „Für die Gerichtshöfe zweiter Instanz sind diejenigen Landeskammern abwechselnd zuständig, in deren Wirkungsbereiche die Sprengel der jeweiligen Gerichtshöfe fallen.“
  * § 18 Abs 3 Satz 1: „Die zuständige Wirtschaftskammer hat für jede Stelle drei Personen vorzuschlagen.“
  * § 18 Abs 3 Satz 2: „Bei Vorschlägen, die für mehrere Stellen erstattet werden, muss die Anzahl der vorgeschlagenen Personen die Anzahl der zu besetzenden Stellen wenigstens um die Hälfte übersteigen; ein Bruchteil ist hiebei als Ganzes in Anschlag zu bringen.“
  * § 18 Abs 4 Satz 1: „Wenn ein fachkundiger Laienrichter in Handelssachen, der infolge Ablaufs seiner Amtszeit auszuscheiden hat, bereit ist, dieses Amt für weitere fünf Jahre zu übernehmen, und zugleich nach dem Beschluss des Personalsenats des Gerichtshofs dessen Wiederbestellung in Aussicht zu nehmen wäre, sowie die Bestellungsvoraussetzungen (§ 16) nach wie vor gegeben sind, hat der Präsident des Gerichtshofs der zuständigen Wirtschaftskammer bei der Aufforderung zur Erstattung des Vorschlags mitzuteilen, dass es ihr freistehe, die Wiederbestellung des ausscheidenden Laienrichters zu beantragen oder einen Vorschlag zur Neubesetzung der Stelle zu erstatten.“
  * § 18 Abs 4 Satz 2: „Nur im letzteren Falle hat der Vorschlag die in Abs. 3 bestimmte Zahl von Personen zu umfassen.“
  * § 18 Abs 5: „Nach Einlangen der Vorschläge der zuständigen Wirtschaftskammer hat der Personalsenat des Gerichtshofs ein Gutachten abzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: §§ 15 bis 18 (je 0 Treffer). Im Volltext ‚fachkundiger Laienrichter‘ und ‚Amtsenthebung‘: 0 Treffer.
Nicht abgefragt: VwGH und VfGH.

## Spannungen

### § 17 Abs 4 verweist auf eine Ziffer 6, die es nicht gibt

Art: Materialien
**Wortlaut:** § 17 Abs 4: ‚Über die Enthebung nach Abs. 2 Z 1 bis 3 und 6‘; Abs 2 hat die Ziffern 1 bis 5.

**Rechtsprechung:** keine (0 Treffer).

**Modell:** Abs 2 Z 1 bis 3 gehen an das Dienstgericht, Z 4 an das Disziplinargericht, Z 5 an den Präsidenten; die genannte Z 6 wird nicht
belegt. Die Regierungsvorlage (1291 BlgNR 27. GP) und der Ausschussbericht (1400) enthalten den Verweis bereits; die Erläuterungen nennen § 30 ASGG als
Vorbild, das sieben Ziffern hat. Alle vorhandenen Ziffern sind abgedeckt, der Verweis geht ins Leere.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 18 Abs 3 Satz 1 verlangt ‚für jede Stelle drei Personen‘, Satz 2 für Vorschläge für mehrere Stellen nur die Hälfte mehr als Stellen. Das Modell
  liest Satz 2 als besondere Regel für den gemeinsamen Vorschlag.
* § 17 Abs 2 Z 1 (Verlust einer Bestellungsvoraussetzung) und Abs 3 (die Altersgrenze führt nicht zum Verlust): das Modell liest Abs 3 als Ausnahme,
  auch für die Enthebung.

## Befunde

§ 17 Abs 3 nimmt das Überschreiten der Altersgrenze des § 16 Abs 1 Z 1 ausdrücklich vom Verlust des Amtes aus; die Grenze wirkt also nur bei der
Bestellung. Für die Wiederbestellung nach § 18 Abs 4 verlangt das Gesetz aber wieder die Voraussetzungen des § 16, also auch die Altersgrenze.

## Annahmen

Das Lebensjahr ist am Geburtstag vollendet; bei einem am 29. Februar Geborenen am 28. Februar eines Nicht-Schaltjahres. Am Tag des fünften Jahrestags
der Bestellung liefert das Modell keine Antwort zum Ablauf der Amtszeit.

## Nicht modelliert

Die Bestellung durch die Bundesministerin, die Zuständigkeit der Wirtschaftskammer nach Sprengeln, das Gutachten des Personalsenats und das Verfahren
nach den Bestimmungen des RStDG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 bis 18 JN | `verweis_z6_leer`, `altersgrenze_kein_amtsverlust`

namespace AustrianLawLean.JN.Laienrichter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- § 15 bis § 18 in der Fassung der ZVN 2022 gelten nur für nach dem 30. April 2022 zu bestellende Laienrichter; für ältere Bestellungen sagt das
Modell nichts.
@key 10001697/p123/abs2/z1/satz2 -/
def neuesRecht (bestellung : Datum) : Bool := Datum.le Geltung.zvn2022Bestellung bestellung

theorem neuesRecht_stichtag : neuesRecht ⟨2022, 4, 30⟩ = false ∧ neuesRecht ⟨2022, 5, 1⟩ = true := by decide

/-- Wo der Senat eine Amtshandlung vornimmt. -/
inductive Ort where
  | gerichtsgebaeude
  | ausserhalb
  deriving DecidableEq, Repr

/-- § 15 Abs 1 Satz 3: Anspruch auf Vergütung nur bei Amtshandlungen außerhalb des Gerichtsgebäudes.
@key 10001697/p15/abs1/satz3
@nicht-modelliert 10001697/p15/abs1/satz1: Ehrenamt ist eine Statusbezeichnung ohne berechenbaren Tatbestand
@nicht-modelliert 10001697/p15/abs1/satz2: der Titel ist eine Statusfolge ohne berechenbaren Tatbestand
@nicht-modelliert 10001697/p15/abs2/satz1: die Bestellung durch die Bundesministerin nach Vorschlägen ist ein Verwaltungsakt ohne prüfbaren Inhalt
@nicht-modelliert 10001697/p15/abs2/satz2: ‚tunlichst‘ ist eine Auswahlleitlinie ohne Rechtsfolge bei Abweichung -/
def verguetung : Ort → Bool
  | .gerichtsgebaeude => false
  | .ausserhalb => true

theorem verguetung_nur_ausserhalb : verguetung .ausserhalb = true ∧ verguetung .gerichtsgebaeude = false := by decide

/-- § 15 Abs 3 Satz 1: Amtszeit von fünf Jahren. Am Jahrestag selbst `none`.
@key 10001697/p15/abs3/satz1 -/
def inDerAmtszeit (bestellt am : Datum) : Option Bool :=
  if !neuesRecht bestellt then none
  else if Datum.lt am (Datum.plusJahre bestellt 5) then some (Datum.le bestellt am)
  else if Datum.lt (Datum.plusJahre bestellt 5) am then some false
  else none

theorem amtszeit_fuenf_jahre :
    inDerAmtszeit ⟨2022, 5, 1⟩ ⟨2027, 4, 30⟩ = some true ∧ inDerAmtszeit ⟨2022, 5, 1⟩ ⟨2027, 5, 1⟩ = none ∧
      inDerAmtszeit ⟨2022, 5, 1⟩ ⟨2027, 5, 2⟩ = some false ∧ inDerAmtszeit ⟨2022, 5, 1⟩ ⟨2022, 4, 30⟩ = some false ∧
      inDerAmtszeit ⟨2022, 4, 30⟩ ⟨2023, 1, 1⟩ = none := by decide

/-- § 15 Abs 3 Satz 2: Die Amtszeit verlängert sich für das Verfahren bis zur Erledigung in dieser Instanz, wenn an einer Tagsatzung mit Beweisaufnahme
teilgenommen wurde.
@key 10001697/p15/abs3/satz2 -/
def verlaengertFuerVerfahren (teilgenommenMitBeweisaufnahme erledigtInInstanz : Bool) : Bool :=
  teilgenommenMitBeweisaufnahme && !erledigtInInstanz

theorem verlaengerung :
    verlaengertFuerVerfahren true false = true ∧ verlaengertFuerVerfahren true true = false ∧ verlaengertFuerVerfahren false false = false := by decide

/-- § 15 Abs 4: das Gelöbnis ist geleistet oder bei Wiederernennung durch Verweisung auf das frühere ersetzt.
@key 10001697/p15/abs4/satz1
@key 10001697/p15/abs4/satz2 -/
def darfAmtAusueben (geleistet wiederernennung verwiesenAufFrueheres : Bool) : Bool :=
  geleistet || (wiederernennung && verwiesenAufFrueheres)

theorem geloebnis_vor_ausuebung :
    darfAmtAusueben false false true = false ∧ darfAmtAusueben false true true = true ∧ darfAmtAusueben false true false = false ∧
      darfAmtAusueben true false false = true := by decide

/-- § 15 Abs 4: Ob der Gelöbnistext das Amtsgeheimnis nennt. Er tat es bis 31. August 2025 (`NOR40243720`). Vor dem 1. Mai 2022 `none`.
@key 10001697/p15/abs4/satz1
@key 10001697/p123/abs3/satz1 -/
def geloebnisNenntAmtsgeheimnis (am : Datum) : Option Bool :=
  if !neuesRecht am then none else some (Datum.lt am Geltung.gelöbnis2025)

theorem geloebnis_text_stichtage :
    geloebnisNenntAmtsgeheimnis ⟨2025, 8, 31⟩ = some true ∧ geloebnisNenntAmtsgeheimnis ⟨2025, 9, 1⟩ = some false ∧
      geloebnisNenntAmtsgeheimnis ⟨2022, 4, 30⟩ = none := by decide

/-- Eine Person, die bestellt werden soll. -/
structure Bewerber where
  geburt : Datum
  wahlrechtNationalrat : Bool
  bereit : Bool
  kenntnisDesGeschaeftsverkehrs : Wertung
  vorgeschlagenVonKammerUndPersonalsenat : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Z 1: das 24. Lebensjahr vollendet, das 65. noch nicht.
@key 10001697/p16@NOR40243721/abs1/z1 -/
def imAlter (geburt am : Datum) : Bool := Datum.le (Datum.plusJahre geburt 24) am && Datum.lt am (Datum.plusJahre geburt 65)

theorem laienrichter_alter_grenzen :
    imAlter ⟨2000, 6, 1⟩ ⟨2024, 5, 31⟩ = false ∧ imAlter ⟨2000, 6, 1⟩ ⟨2024, 6, 1⟩ = true ∧ imAlter ⟨1960, 6, 1⟩ ⟨2025, 5, 31⟩ = true ∧
      imAlter ⟨1960, 6, 1⟩ ⟨2025, 6, 1⟩ = false := by decide

/-- § 16 Abs 1: Alle Voraussetzungen müssen vorliegen.
@key 10001697/p16@NOR40243721/abs1/satz1
@key 10001697/p16@NOR40243721/abs1/z1
@key 10001697/p16@NOR40243721/abs1/z2
@key 10001697/p16@NOR40243721/abs1/z3
@key 10001697/p16@NOR40243721/abs1/z4 -/
def bestellbar (b : Bewerber) (am : Datum) : Option Wertung :=
  if !neuesRecht am then none
  else some (((Wertung.ofBool (imAlter b.geburt am && b.wahlrechtNationalrat && b.bereit)).und b.kenntnisDesGeschaeftsverkehrs).und
    (Wertung.ofBool b.vorgeschlagenVonKammerUndPersonalsenat))

def musterBewerber : Bewerber :=
  { geburt := ⟨1980, 1, 1⟩, wahlrechtNationalrat := true, bereit := true, kenntnisDesGeschaeftsverkehrs := .ja,
    vorgeschlagenVonKammerUndPersonalsenat := true }

theorem bestellbar_alle_voraussetzungen :
    bestellbar musterBewerber ⟨2026, 1, 1⟩ = some .ja ∧
      bestellbar { musterBewerber with wahlrechtNationalrat := false } ⟨2026, 1, 1⟩ = some .nein ∧
      bestellbar { musterBewerber with bereit := false } ⟨2026, 1, 1⟩ = some .nein ∧
      bestellbar { musterBewerber with kenntnisDesGeschaeftsverkehrs := .offen } ⟨2026, 1, 1⟩ = some .offen ∧
      bestellbar { musterBewerber with vorgeschlagenVonKammerUndPersonalsenat := false } ⟨2026, 1, 1⟩ = some .nein ∧
      bestellbar { musterBewerber with geburt := ⟨1950, 1, 1⟩ } ⟨2026, 1, 1⟩ = some .nein ∧
      bestellbar musterBewerber ⟨2022, 1, 1⟩ = none := by decide

/-- Die Berufsgruppen des § 16 Abs 2. -/
inductive Berufsgruppe where
  | einzelunternehmerImFirmenbuch
  | sonstigerUnternehmer
  | unbeschraenktHaftenderGesellschafter
  | organmitgliedJuristischePerson
  | leitendeStellung (seitMehrerenJahren : Wertung)
  | andere
  deriving DecidableEq, Repr

/-- § 16 Abs 2: wer vorgeschlagen werden kann. Für andere Gruppen sagt die Aufzählung nichts Ausdrückliches (`offen`).
@key 10001697/p16@NOR40243721/abs2/satz1
@key 10001697/p16@NOR40243721/abs2/lita
@key 10001697/p16@NOR40243721/abs2/litb
@key 10001697/p16@NOR40243721/abs2/litc
@key 10001697/p16@NOR40243721/abs2/litd
@key 10001697/p16@NOR40243721/abs2/lite -/
def vorschlagbar : Berufsgruppe → Wertung
  | .einzelunternehmerImFirmenbuch => .ja
  | .sonstigerUnternehmer => .ja
  | .unbeschraenktHaftenderGesellschafter => .ja
  | .organmitgliedJuristischePerson => .ja
  | .leitendeStellung w => w
  | .andere => .offen

theorem berufsgruppen :
    vorschlagbar .einzelunternehmerImFirmenbuch = .ja ∧ vorschlagbar .sonstigerUnternehmer = .ja ∧
      vorschlagbar .unbeschraenktHaftenderGesellschafter = .ja ∧ vorschlagbar .organmitgliedJuristischePerson = .ja ∧
      vorschlagbar (.leitendeStellung .nein) = .nein ∧ vorschlagbar .andere = .offen := by decide

/-- Was das Amt beenden kann. -/
inductive Ereignis where
  | ablaufDerAmtszeit
  | amtsenthebung
  | tod
  | verlustDerUnternehmereigenschaft
  | loeschungDerFirma
  | ausscheidenAusDemUnternehmen
  | ueberschreitenDerAltersgrenze
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 3: Das Amt endet mit Ablauf, Enthebung oder Tod. Die Vorgänge des Abs 3 beenden es nicht.
@key 10001697/p17/abs1/satz1
@key 10001697/p17/abs1/z1
@key 10001697/p17/abs1/z2
@key 10001697/p17/abs1/z3
@key 10001697/p17/abs3 -/
def amtEndet : Ereignis → Bool
  | .ablaufDerAmtszeit => true
  | .amtsenthebung => true
  | .tod => true
  | .verlustDerUnternehmereigenschaft => false
  | .loeschungDerFirma => false
  | .ausscheidenAusDemUnternehmen => false
  | .ueberschreitenDerAltersgrenze => false

theorem altersgrenze_kein_amtsverlust :
    amtEndet .ueberschreitenDerAltersgrenze = false ∧ amtEndet .verlustDerUnternehmereigenschaft = false ∧
      amtEndet .loeschungDerFirma = false ∧ amtEndet .ausscheidenAusDemUnternehmen = false ∧ amtEndet .ablaufDerAmtszeit = true ∧
      amtEndet .amtsenthebung = true ∧ amtEndet .tod = true := by decide

/-- Bestellungsvoraussetzungen, die später wegfallen können. -/
inductive Voraussetzung where
  | wahlrecht
  | bereitschaft
  | kenntnisse
  | altersgrenze
  deriving DecidableEq, Repr

/-- § 17 Abs 2: die Enthebungsgründe. -/
inductive Grund where
  | verlustEinerVoraussetzung (v : Voraussetzung)
  | gesundheit
  | pflichtvernachlaessigung (wiederholt genuegendEntschuldigt : Wertung)
  | ansehenswidrigesVerhalten (verhalten : Wertung)
  | eigenesErsuchen
  deriving DecidableEq, Repr

/-- § 17 Abs 2: Ob ein Laienrichter zu entheben ist. Die Altersgrenze ist nach Abs 3 kein Grund. Ob eine Entschuldigung genügt (Z 3), ist eine
Wertung.
@key 10001697/p17/abs2/satz1
@key 10001697/p17/abs2/z1
@key 10001697/p17/abs2/z2
@key 10001697/p17/abs2/z3
@key 10001697/p17/abs2/z4
@key 10001697/p17/abs2/z5 -/
def zuEntheben : Grund → Wertung
  | .verlustEinerVoraussetzung .altersgrenze => .nein
  | .verlustEinerVoraussetzung _ => .ja
  | .gesundheit => .ja
  | .pflichtvernachlaessigung wiederholt genuegendEntschuldigt => wiederholt.und genuegendEntschuldigt.nicht
  | .ansehenswidrigesVerhalten v => v
  | .eigenesErsuchen => .ja

theorem enthebungsgruende :
    zuEntheben (.verlustEinerVoraussetzung .wahlrecht) = .ja ∧ zuEntheben (.verlustEinerVoraussetzung .altersgrenze) = .nein ∧
      zuEntheben .gesundheit = .ja ∧ zuEntheben (.pflichtvernachlaessigung .ja .nein) = .ja ∧
      zuEntheben (.pflichtvernachlaessigung .ja .ja) = .nein ∧ zuEntheben (.pflichtvernachlaessigung .offen .nein) = .offen ∧
      zuEntheben (.pflichtvernachlaessigung .ja .offen) = .offen ∧
      zuEntheben (.ansehenswidrigesVerhalten .nein) = .nein ∧ zuEntheben .eigenesErsuchen = .ja := by decide

/-- Wer über die Enthebung entscheidet. -/
inductive Organ where
  | dienstgericht
  | disziplinargericht
  | praesidentDesGerichtshofs
  deriving DecidableEq, Repr

/-- § 17 Abs 4 und 5, nach der Ziffer des Abs 2. Die von Abs 4 genannte Z 6 gibt es nicht.
@key 10001697/p17/abs4
@key 10001697/p17/abs5 -/
def entscheidetUeberEnthebung : Nat → Option Organ
  | 1 | 2 | 3 => some .dienstgericht
  | 4 => some .disziplinargericht
  | 5 => some .praesidentDesGerichtshofs
  | _ => none

/-- Die Ziffern, die Abs 4 für das Dienstgericht nennt. -/
def abs4NenntDienstgericht : List Nat := [1, 2, 3, 6]

/-- Die Ziffern, die Abs 2 hat. -/
def abs2Ziffern : List Nat := [1, 2, 3, 4, 5]

/-- Der Verweis auf Z 6 geht ins Leere; jede vorhandene Ziffer hat trotzdem genau ein Organ.
@key 10001697/p17/abs4 -/
theorem verweis_z6_leer :
    6 ∈ abs4NenntDienstgericht ∧ 6 ∉ abs2Ziffern ∧ entscheidetUeberEnthebung 6 = none ∧
      abs2Ziffern.all (fun z => (entscheidetUeberEnthebung z).isSome) = true := by decide

theorem enthebung_organe :
    abs2Ziffern.map entscheidetUeberEnthebung =
      [some .dienstgericht, some .dienstgericht, some .dienstgericht, some .disziplinargericht, some .praesidentDesGerichtshofs] := by decide

/-- Eine Sanktion im Disziplinarverfahren. -/
inductive Sanktion where
  | amtsenthebung
  | andereStrafe
  deriving DecidableEq, Repr

/-- § 17 Abs 4: außer der Enthebung darf keine Strafe verhängt werden.
@key 10001697/p17/abs4 -/
def sanktionZulaessig : Sanktion → Bool
  | .amtsenthebung => true
  | .andereStrafe => false

theorem nur_enthebung : sanktionZulaessig .amtsenthebung = true ∧ sanktionZulaessig .andereStrafe = false := by decide

/-- § 18 Abs 1: Die Aufforderung an die Wirtschaftskammer muss bei mehreren Stellen deren Anzahl enthalten.
@key 10001697/p18/abs1/satz1
@key 10001697/p18/abs1/satz2
@nicht-modelliert 10001697/p18/abs2/satz1: hängt von den Sprengeln der Gerichtshöfe ab, die außerhalb dieses Gesetzes liegen
@nicht-modelliert 10001697/p18/abs2/satz2: abwechselnde Zuständigkeit ohne Reihenfolge im Gesetz -/
def aufforderungVollstaendig (stellen : Nat) (genannteAnzahl : Option Nat) : Bool :=
  decide (stellen ≤ 1) || genannteAnzahl == some stellen

theorem aufforderung_mit_anzahl :
    aufforderungVollstaendig 1 none = true ∧ aufforderungVollstaendig 2 none = false ∧ aufforderungVollstaendig 2 (some 2) = true ∧
      aufforderungVollstaendig 2 (some 3) = false := by decide

/-- § 18 Abs 3: Mindestzahl der vorzuschlagenden Personen. Ein Vorschlag für mehrere Stellen muss die Stellenzahl um die Hälfte übersteigen, ein
Bruchteil gilt als Ganzes; sonst drei je Stelle. `none`: keine Stelle.
@key 10001697/p18/abs3/satz1
@key 10001697/p18/abs3/satz2 -/
def mindestVorschlaege (stellen : Nat) (gemeinsam : Bool) : Option Nat :=
  if stellen = 0 then none
  else if gemeinsam && decide (2 ≤ stellen) then some (stellen + (stellen + 1) / 2)
  else some (3 * stellen)

theorem vorschlaege_zahl :
    mindestVorschlaege 0 false = none ∧ mindestVorschlaege 1 false = some 3 ∧ mindestVorschlaege 1 true = some 3 ∧
      mindestVorschlaege 2 true = some 3 ∧ mindestVorschlaege 3 true = some 5 ∧ mindestVorschlaege 4 true = some 6 ∧
      mindestVorschlaege 3 false = some 9 := by decide

/-- Die Voraussetzungen der Mitteilung nach § 18 Abs 4 Satz 1. -/
structure Ausscheiden where
  wegenAblaufs : Bool
  bereitFuerFuenfWeitereJahre : Bool
  wiederbestellungNachPersonalsenat : Bool
  voraussetzungenNochGegeben : Wertung
  deriving DecidableEq, Repr

/-- § 18 Abs 4 Satz 1: Ob der Präsident mitteilen muss, dass die Kammer die Wiederbestellung beantragen kann.
@key 10001697/p18/abs4/satz1
@nicht-modelliert 10001697/p18/abs5: die Pflicht zum Gutachten hat keinen berechenbaren Inhalt -/
def mitteilungWiederbestellung (a : Ausscheiden) : Wertung :=
  (Wertung.ofBool (a.wegenAblaufs && a.bereitFuerFuenfWeitereJahre && a.wiederbestellungNachPersonalsenat)).und a.voraussetzungenNochGegeben

theorem mitteilung_voraussetzungen :
    mitteilungWiederbestellung ⟨true, true, true, .ja⟩ = .ja ∧ mitteilungWiederbestellung ⟨false, true, true, .ja⟩ = .nein ∧
      mitteilungWiederbestellung ⟨true, false, true, .ja⟩ = .nein ∧ mitteilungWiederbestellung ⟨true, true, false, .ja⟩ = .nein ∧
      mitteilungWiederbestellung ⟨true, true, true, .offen⟩ = .offen := by decide

/-- Was die Kammer nach der Mitteilung tut. -/
inductive Antwort where
  | wiederbestellungBeantragen
  | neubesetzungVorschlagen
  deriving DecidableEq, Repr

/-- § 18 Abs 4 Satz 2: Nur der Vorschlag zur Neubesetzung muss die Zahl des Abs 3 umfassen.
@key 10001697/p18/abs4/satz2 -/
def mindestNachMitteilung (antwort : Antwort) (stellen : Nat) (gemeinsam : Bool) : Option Nat :=
  match antwort with
  | .wiederbestellungBeantragen => none
  | .neubesetzungVorschlagen => mindestVorschlaege stellen gemeinsam

theorem zahl_nur_bei_neubesetzung :
    mindestNachMitteilung .wiederbestellungBeantragen 1 false = none ∧ mindestNachMitteilung .neubesetzungVorschlagen 1 false = some 3 := by decide

theorem am_tag_der_bestellung : inDerAmtszeit ⟨2022, 5, 1⟩ ⟨2022, 5, 1⟩ = some true := by decide

/-- Von den in Abs 4 genannten Ziffern gehen 1 bis 3 an das Dienstgericht, nur 6 läuft ins Leere; Abs 2 zählt von 1 bis 5. -/
theorem abs4_ziffern_einzeln :
    abs4NenntDienstgericht.filter (fun z => entscheidetUeberEnthebung z == some .dienstgericht) = [1, 2, 3] ∧
      abs4NenntDienstgericht.filter (fun z => (entscheidetUeberEnthebung z).isNone) = [6] ∧ abs2Ziffern = List.range' 1 5 := by decide

theorem gemeinsamer_neuvorschlag : mindestNachMitteilung .neubesetzungVorschlagen 3 true = some 5 := by decide

end AustrianLawLean.JN.Laienrichter
