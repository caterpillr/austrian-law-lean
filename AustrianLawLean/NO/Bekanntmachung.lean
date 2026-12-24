import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bekanntmachung einer Erklärung durch den Notar (§§ 83 bis 86a NO)

Wie beweise ich, dass jemand meine Erklärung bekommen hat? Ablauf der Bekanntmachung durch den Notar, Antwortfrist, Ersatzempfänger und Nachweis.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 83 (`NOR40097908`), § 84 (`NOR40015734`), § 85 (`NOR40124533`), § 86 (`NOR40072194`), § 86a (`NOR40015737`).

Zitate:
* **§ 83 NO:**
  * § 83 Abs 1 Satz 1: „Beurkundung über Erklärungen, welche eine Partei einer anderen machen will, ist der Notar berufen, zu ertheilen, wenn durch die Erklärung rechtliche Wirkungen begründet werden sollen.“
  * § 83 Abs 1 Satz 2: „Die Beurkundung über die Bekanntmachung von Erklärungen sowie über die Zustellung von Urkunden kann nicht in elektronischer Form erfolgen.“
  * § 83 Abs 2 Satz 1: „Ueber das Verlangen der Partei hat der Notar ein Protokoll aufzunehmen und darin die bekannt zu machende Erklärung wörtlich anzuführen.“
  * § 83 Abs 2 Satz 2: „Das Protokoll ist von der Partei zu unterzeichnen.“
  * § 83 Abs 2 Satz 3: „(§.“
  * § 83 Abs 2 Satz 4: „82.)“
  * § 83 Abs 3: „Mit dem Protokolle hat sich der Notar in das von der ansuchenden Partei angegebene Locale zu der Gegenpartei zu begeben und ihr die Erklärung vorzutragen.“
  * § 83 Abs 4 Satz 1: „Ueber die Thatsache der Bekanntmachung und den Zeitpunct derselben hat der Notar eine Fortsetzung des Protokolls aufzunehmen.“
  * § 83 Abs 4 Satz 2: „Die von der Gegenpartei ertheilte Antwort darf nur dann in das Protokoll aufgenommen werden, wenn die letztere dieß verlangt oder gestattet, und zum Zeichen ihrer Zustimmung das Protokoll unterzeichnet.“
  * § 83 Abs 4 Satz 3: „(§.“
  * § 83 Abs 4 Satz 4: „82, Absatz 2.)“
  * § 83 Abs 5 Satz 1: „Enthält die Erklärung die Aufforderung an die Gegenpartei, von einem ihr eingeräumten Recht innerhalb der in der Erklärung angeführten Frist Gebrauch zu machen, wobei dieses wirksam nur gegenüber dem die Bekanntmachung beurkundenden Notar innerhalb der zur Verfügung stehenden Frist erfolgen kann, so hat der Notar mit der Bekanntmachung der Erklärung der Partei die Gegenpartei darauf ausdrücklich hinzuweisen und daß dies geschehen sei, in das fortgesetzte Protokoll aufzunehmen.“
  * § 83 Abs 5 Satz 2: „In einem solchen Fall ist darin auch anzugeben, ob der Notar die Gegenpartei kennt oder auf welche Art ihm ihre Identität bestätigt worden ist (§ 55).“
  * § 83 Abs 5 Satz 3: „Unmittelbar nach Ablauf der Frist hat der Notar eine neuerliche Fortsetzung des Protokolls aufzunehmen und darin anzuführen, ob innerhalb der Frist eine Antwort eingelangt ist und welchen Inhalt die Antwort hat.“
  * § 83 Abs 6: „Begehrt die Partei die Bekanntmachung auf schriftlichem Weg, so hat der Notar dies im Protokoll ausdrücklich anzuführen und die Zustellung nach § 85 Abs. 1 vorzunehmen.“
* **§ 84 NO:**
  * § 84 Abs 1 Satz 1: „Ueber die Bekanntmachung ist der ersuchenden Partei, und wenn die Gegenpartei es verlangt, auch dieser eine Beurkundung in Urschrift zu ertheilen.“
  * § 84 Abs 1 Satz 2: „In der Beurkundung müssen die Namen beider Parteien, der wörtliche Inhalt, Tag, Monat und Jahr, und wenn nöthig, auch die Stunde der Bekanntmachung enthalten sein.“
  * § 84 Abs 1 Satz 3: „Die von der Gegenpartei ertheilte Antwort darf in die Beurkundung nur aufgenommen werden, wenn dieselbe in das Protokoll aufgenommen wurde.“
  * § 84 Abs 1 Satz 4: „(§.“
  * § 84 Abs 1 Satz 5: „83.)“
  * § 84 Abs 1a Satz 1: „Wurde eine Erklärung mit einer Aufforderung nach § 83 Abs. 5 durch den Notar mündlich oder durch Übersendung nach § 85 Abs. 1 bekanntgemacht, so hat der Notar in der Beurkundung auch anzugeben, ob innerhalb der in der Erklärung angeführten Frist von der Gegenpartei eine Antwort eingelangt ist.“
  * § 84 Abs 1a Satz 2: „Der wörtliche Inhalt der fristgerecht eingelangten Antwort sowie Jahr, Monat, Tag und erforderlichenfalls Stunde des Einlangens der Erklärung der Gegenpartei sind ebenfalls in die Beurkundung aufzunehmen.“
  * § 84 Abs 2 Satz 1: „Sofern die Voraussetzungen hiezu vorliegen (§ 55), ist auf Verlangen der ersuchenden Partei anzugeben, ob der Notar die Partei kennt oder auf welche Art ihm ihre Identität bestätigt worden ist.“
  * § 84 Abs 2 Satz 2: „Außer diesem Fall haftet der Notar nicht für die Identität der ersuchenden Partei.“
* **§ 85 NO:**
  * § 85 Abs 1 Satz 1: „Ist die Partei, welcher die Erklärung gemacht werden sollte, in dem angegebenen Lokal nicht anzutreffen oder verweigert sie dem Notar den Zutritt, die Anhörung oder im Fall des § 83 Abs. 5 die Identitätsfeststellung, so hat der Notar dies zu protokollieren und entweder der Gegenpartei eine Beurkundung mittels eingeschriebener Postsendung mit Rückschein zuzustellen oder dem Gericht vorzulegen, welches die Zustellung mit Zustellnachweis zu verfügen hat.“
  * § 85 Abs 1 Satz 2: „Die Zustellung an einen Ersatzempfänger ist zulässig.“
  * § 85 Abs 2: „Der Vorgang ist in dem Protokolle und in der Beurkundung anzuführen und zugleich zu bemerken, was zur Verständigung der Gegenpartei vorgekehrt worden ist.“
* **§ 86 NO:**
  * § 86 Abs 1 Satz 1: „Die Partei, welche einer anderen eine Erklärung bekannt machen will (§.“
  * § 86 Abs 1 Satz 2: „83), kann das Verlangen an den Notar auch brieflich, telegraphisch, per Telefax oder auf elektronischem Weg stellen; der Brief, das Telegramm, das Telefax oder der Papierausdruck der elektronischen Zusendung vertritt in diesem Falle die Stelle des Protokollaransuchens und ist dem aufzunehmenden Protokolle beizuheften.“
  * § 86 Abs 2: „In der Beurkundung hat der Notar anzuführen, daß ein Ersuchen in der obigen Weise an ihn gestellt worden sei.“
* **§ 86a NO:**
  * § 86a: „Wurde eine Erklärung der Gegenpartei unter Einhaltung der in den §§ 83 ff angeführten Vorschriften bekannt gemacht, so gilt dies als Nachweis der ordnungsgemäßen Bekanntmachung der Erklärung an die Gegenpartei.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚NO §83‘ (1 Treffer), ‚§85‘ (1 Treffer), ‚§84‘, ‚§86‘, ‚§86a‘ (0 Treffer); Volltextsuche ‚Bekanntmachung Erklärung Notar Protokoll § 83 NO‘ (2 Treffer, beide gelesen). Nicht abgefragt: VwGH, VfGH.

* §§ 83, 85, OGH **RS0123747** (`ECLI:AT:OGH0002:2008:RS0123747`, 5Ob274/07s): »Bei der Bestätigung einer vom Notar nach § 83 Abs 5 NO iVm § 85 NO veranlassten Zustellung (Intimation) mittels Einschreibens iSd § 2 Z 9 PostG 1997 handelt es sich daher nicht um eine öffentliche Urkunde nach dem GBG.« Einordnung: Das Einschreiben ist keine öffentliche Urkunde im Sinn des Grundbuchsrechts; `bekanntmachungNachweis86a` gibt nur die Aussage der NO.
* § 83 Abs 5, OGH 5 Ob 52/21i (27. Mai 2021, im Volltext gelesen): Der Notar kann im Weg der Intimation nur eine Frist setzen, die der Vereinbarung oder der dispositiven Rechtslage entspricht. Einordnung: Eingabe `fristEnde` in `antwortRechtzeitig83` ist diese Frist; ihre Richtigkeit wird nicht geprüft.
* § 83, OGH 5 Ob 22/26k (30. Juli 2026, im Volltext gelesen): Die Intimation ist geeignet, die Nichtausübung eines Vorkaufsrechts grundbuchsfähig nachzuweisen; über die Auslegung der eingelangten Erklärungen entscheidet das Grundbuchsverfahren nicht. Einordnung: Nachweis im Grundbuch nicht gerechnet.

## Spannungen

**Wortlautfragen:**
* § 86a sagt, die Einhaltung der §§ 83 ff ‚gilt als Nachweis der ordnungsgemäßen Bekanntmachung‘; über den Zugang anderer Erklärungen oder ein Fehlschlagen sagt er nichts.
* § 83 Abs 5 nennt keine Regel für ein Fristende an einem freien Tag; die Frist steht in der Erklärung. Gerechnet ist § 903 Satz 3 ABGB: Der bestimmte letzte Tag rückt, ‚vorbehaltlich gegenteiliger Vereinbarung‘, auf den nächsten Werktag.
* § 83 Abs 4 Satz 2 lässt die Antwort nur mit Zustimmung ins Protokoll; Abs 5 Satz 3 verlangt nach Fristablauf in der neuen Fortsetzung ohnehin, ob und mit welchem Inhalt geantwortet wurde.

## Befunde

* **Nachweis:** Der Notar trägt die Erklärung vor oder stellt sie zu; die Einhaltung der §§ 83 ff gilt als Nachweis der Bekanntmachung (`no_nachweis_beispiele`).
* **Antwort** beim Vortragen kommt in das Protokoll nur, wenn die Gegenpartei das verlangt oder gestattet und unterschreibt (`no_antwort_protokoll`); bei einer Aufforderung mit Frist hält der Notar nach Fristablauf in jedem Fall fest, was eingelangt ist (`no_pflichten_835`).
* **Fristende am Wochenende:** Die Antwort ist noch am nächsten Werktag rechtzeitig, wenn nichts anderes vereinbart ist (`no_antwortfrist_beispiele`).
* **Nachweis ist nicht in jedem Fall Zugang:** § 86a betrifft die ordnungsgemäße Bekanntmachung; ob die Erklärung im Sinn des § 862a ABGB zugegangen ist, etwa bei Zustellung nach § 85, sagt er nicht.
* **Nicht angetroffen oder verweigert:** Protokoll und Zustellung per Einschreiben mit Rückschein oder über das Gericht; ein Ersatzempfänger ist zulässig (`no_ersatzzustellung`).

## Annahmen

* Die Antwort an den Notar ist eine Erklärung bis zum Ende der Frist (§ 903 Satz 3 ABGB, `AustrianLawLean.Grundlagen.MaterielleFrist.inFrist`; Karfreitag offen wie dort). Ob die Frist der Erklärung der Vereinbarung oder dem Gesetz entspricht, wird nicht geprüft. Die Funktionen gelten ab den Fassungen: § 83 ab 1. 7. 2008, § 84 und § 86a ab 1. 11. 1993, § 85 ab 1. 5. 2011, § 86 ab 1. 7. 2007; davor `none`.

## Nicht modelliert

* @nicht-modelliert p83/abs2/satz3: Nur der Rest des Verweises ‚(§.‘.
* @nicht-modelliert p83/abs2/satz4: Verweis auf § 82 (‚82.)‘).
* @nicht-modelliert p83/abs4/satz3: Nur ‚(§.‘.
* @nicht-modelliert p83/abs4/satz4: Verweis auf § 82 Abs 2 (‚82, Absatz 2.)‘).
* @nicht-modelliert p84/abs1/satz4: Nur ‚(§.‘.
* @nicht-modelliert p84/abs1/satz5: Verweis ‚83.)‘.
* @nicht-modelliert p86/abs1/satz1: Erster Satzteil (‚… (§.‘); die Regel steht in Satz 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83 bis 86a NO (Bekanntmachung von Erklärungen, Antwortfrist, Zustellung an Ersatzempfänger, Nachweis), OGH RS0123747 | `no_nachweis_beispiele`, `no_antwort_protokoll`, `no_pflichten_835`, `no_antwortfrist_beispiele`, `no_ersatzzustellung`

namespace AustrianLawLean.NO.Bekanntmachung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-! ## § 83: Ablauf -/

/-- **§ 83 Abs 1 Satz 1:** Ist der Notar zur Beurkundung berufen? Wenn durch die Erklärung rechtliche Wirkungen begründet werden sollen; für andere sagt der Satz nichts.
    * @key p83/abs1/satz1 -/
def berufen83 (stichtag : Datum) (soll : Bool) : Option Ausgang :=
  abFassung ⟨2008, 7, 1⟩ stichtag (if soll then .besteht else .nichtGeregelt)

/-- **§ 83 Abs 1 Satz 2:** Darf die Beurkundung über Bekanntmachung oder Zustellung elektronisch erfolgen? Nein.
    * @key p83/abs1/satz2 -/
def elektronisch83 (stichtag : Datum) : Option Ausgang := abFassung ⟨2008, 7, 1⟩ stichtag .ausgeschlossen

/-- Die Schritte bei mündlicher Bekanntmachung. -/
structure Protokoll83 where
  erklaerungWoertlich : Bool
  vonParteiUnterzeichnet : Bool
  /-- Der Notar hat sich zur Gegenpartei in das angegebene Lokal begeben und vorgetragen. -/
  vorgetragen : Bool
  /-- Tatsache und Zeitpunkt in der Fortsetzung des Protokolls. -/
  fortsetzungMitZeitpunkt : Bool
  deriving DecidableEq, Repr

/-- **§ 83 Abs 2 bis 4 Satz 1:** Ist mündlich gehörig bekanntgemacht?
    * @key p83/abs2/satz1
    * @key p83/abs2/satz2
    * @key p83/abs3
    * @key p83/abs4/satz1 -/
def muendlichGehoerig83 (stichtag : Datum) (p : Protokoll83) : Option Bool :=
  abFassung ⟨2008, 7, 1⟩ stichtag (p.erklaerungWoertlich && p.vonParteiUnterzeichnet && p.vorgetragen && p.fortsetzungMitZeitpunkt)

/-- **§ 83 Abs 4 Satz 2:** Darf die Antwort der Gegenpartei in das Protokoll über die Bekanntmachung? Nur, wenn sie es verlangt oder gestattet und unterzeichnet. Ausnahme: Im Fall des Abs 5 führt der Notar nach Fristablauf in einer neuen Fortsetzung in jedem Fall an,
    ob und mit welchem Inhalt eine Antwort eingelangt ist (Abs 5 Satz 3, `offeneAufgaben835`).
    * @key p83/abs4/satz2 -/
def antwortAufnehmen83 (stichtag : Datum) (verlangtOderGestattet unterzeichnet : Bool) : Option Ausgang :=
  abFassung ⟨2008, 7, 1⟩ stichtag (if verlangtOderGestattet && unterzeichnet then .besteht else .ausgeschlossen)

/-- Die Erklärung, die zur Ausübung eines Rechts auffordert. -/
structure Aufforderung835 where
  /-- Die Erklärung fordert die Gegenpartei auf, von einem eingeräumten Recht Gebrauch zu machen. -/
  fordertAusuebung : Bool
  /-- Die Frist ist in der Erklärung angeführt. -/
  fristAngefuehrt : Bool
  /-- Die Ausübung ist wirksam nur gegenüber dem beurkundenden Notar möglich. -/
  nurGegenueberNotar : Bool
  deriving DecidableEq, Repr

/-- Was der Notar dann zusätzlich tut. -/
inductive Aufgabe835 where
  /-- Satz 1: ausdrücklich hinweisen und den Hinweis in das fortgesetzte Protokoll aufnehmen. -/
  | hinweisMitVermerk
  /-- Satz 2: angeben, ob er die Gegenpartei kennt oder wie ihre Identität bestätigt wurde. -/
  | identitaetAngeben
  /-- Satz 3: unmittelbar nach Fristablauf neue Fortsetzung mit Antwort und Inhalt. -/
  | fortsetzungNachFristablauf
  deriving DecidableEq, Repr

/-- **§ 83 Abs 5:** Welche der zusätzlichen Aufgaben sind noch offen? Sie treffen den Notar nur, wenn die Erklärung zur Ausübung eines Rechts innerhalb der angeführten Frist auffordert und die Ausübung wirksam nur ihm gegenüber möglich ist.
    * @key p83/abs5/satz1
    * @key p83/abs5/satz2
    * @key p83/abs5/satz3 -/
def offeneAufgaben835 (stichtag : Datum) (a : Aufforderung835) (erledigt : List Aufgabe835) : Option (List Aufgabe835) :=
  abFassung ⟨2008, 7, 1⟩ stichtag
    (if a.fordertAusuebung && a.fristAngefuehrt && a.nurGegenueberNotar then
       [.hinweisMitVermerk, .identitaetAngeben, .fortsetzungNachFristablauf].filter (fun x => !erledigt.contains x)
     else [])

/-- **§ 83 Abs 5 mit § 903 Satz 3 ABGB:** Ist die Antwort, die am Tag `eingelangt` beim Notar einlangt, rechtzeitig? Fällt der letzte Tag der Frist auf einen Samstag, Sonntag oder Feiertag, tritt an seine Stelle der nächste Werktag, außer es ist Gegenteiliges vereinbart. -/
def antwortRechtzeitig83 (stichtag : Datum) (fristEnde eingelangt : Datum) (gegenteiligeVereinbarung : Bool) : Option Wertung :=
  abFassung ⟨2008, 7, 1⟩ stichtag
    (if gegenteiligeVereinbarung then Wertung.ofBool (Datum.le eingelangt fristEnde) else inFrist (argKalender .offen) fristEnde eingelangt)

/-- **§ 83 Abs 6:** Schriftlich begehrte Bekanntmachung: im Protokoll anführen und Zustellung nach § 85 Abs 1 vornehmen.
    * @key p83/abs6 -/
def schriftlicherWeg83 (stichtag : Datum) (schriftlichBegehrt imProtokollAngefuehrt zugestellt : Bool) : Option Bool :=
  abFassung ⟨2008, 7, 1⟩ stichtag (!schriftlichBegehrt || (imProtokollAngefuehrt && zugestellt))

/-! ## § 84: Die Beurkundung -/

/-- Wer eine Beurkundung erhält. -/
inductive Empfaenger84 where
  | ersuchendePartei | gegenpartei
  deriving DecidableEq, Repr

/-- **§ 84 Abs 1 Satz 1:** Die ersuchende Partei bekommt die Beurkundung, die Gegenpartei auf ihr Verlangen.
    * @key p84/abs1/satz1 -/
def beurkundungAn84 (stichtag : Datum) (gegenparteiVerlangt : Bool) : Option (List Empfaenger84) :=
  abFassung ⟨1993, 11, 1⟩ stichtag (.ersuchendePartei :: (if gegenparteiVerlangt then [.gegenpartei] else []))

/-- Der Inhalt der Beurkundung. -/
structure Inhalt84 where
  beideNamen : Bool
  woertlicherInhalt : Bool
  tagMonatJahr : Bool
  stundeNoetig : Bool
  stunde : Bool
  deriving DecidableEq, Repr

/-- **§ 84 Abs 1 Satz 2:** Ist die Beurkundung vollständig?
    * @key p84/abs1/satz2 -/
def beurkundungVollstaendig84 (stichtag : Datum) (i : Inhalt84) : Option Bool :=
  abFassung ⟨1993, 11, 1⟩ stichtag (i.beideNamen && i.woertlicherInhalt && i.tagMonatJahr && (!i.stundeNoetig || i.stunde))

/-- **§ 84 Abs 1 Satz 3:** Darf die Antwort in die Beurkundung? Nur, wenn sie im Protokoll steht.
    * @key p84/abs1/satz3 -/
def antwortInBeurkundung84 (stichtag : Datum) (imProtokoll : Bool) : Option Ausgang :=
  abFassung ⟨1993, 11, 1⟩ stichtag (if imProtokoll then .nichtGeregelt else .ausgeschlossen)

/-- **§ 84 Abs 1a:** Nach einer Aufforderung nach § 83 Abs 5, mündlich oder durch Übersendung nach § 85 Abs 1 bekanntgemacht: Angabe, ob fristgerecht geantwortet wurde; bei fristgerechter Antwort deren wörtlicher Inhalt und Einlangen.
    * @key p84/abs1a/satz1
    * @key p84/abs1a/satz2 -/
def angaben841a (stichtag : Datum) (aufforderungNach835 fristgerechteAntwort : Bool) : Option (Ausgang × Ausgang) :=
  abFassung ⟨1993, 11, 1⟩ stichtag
    (if !aufforderungNach835 then (.nichtGeregelt, .nichtGeregelt)
     else (.besteht, if fristgerechteAntwort then .besteht else .nichtGeregelt))

/-- **§ 84 Abs 2:** Identität: auf Verlangen der ersuchenden Partei angeben (wenn § 55 vorliegt); sonst haftet der Notar nicht für die Identität.
    * @key p84/abs2/satz1
    * @key p84/abs2/satz2 -/
def haftungIdentitaet84 (stichtag : Datum) (aufVerlangenAngegeben : Bool) : Option Ausgang :=
  abFassung ⟨1993, 11, 1⟩ stichtag (if aufVerlangenAngegeben then .nichtGeregelt else .ausgeschlossen)

/-! ## §§ 85, 86: nicht angetroffen, Verlangen -/

/-- Warum die Bekanntmachung nicht gelingt. -/
inductive Hindernis85 where
  | nichtAnzutreffen | zutrittVerweigert | anhoerungVerweigert
  /-- Identitätsfeststellung verweigert, nur im Fall des § 83 Abs 5. -/
  | identitaetsfeststellungVerweigert
  deriving DecidableEq, Repr

/-- Die Zustellung nach § 85 Abs 1. -/
structure Ersatz85 where
  protokollieren : Bool
  einschreibenMitRueckscheinOderGericht : Ausgang
  ersatzempfaenger : Ausgang
  deriving DecidableEq, Repr

/-- **§ 85 Abs 1:** Was geschieht, wenn die Gegenpartei nicht angetroffen wird oder den Zutritt, die Anhörung oder (im Fall des § 83 Abs 5) die Identitätsfeststellung verweigert? Protokollieren und Zustellung mittels eingeschriebener Postsendung mit Rückschein oder über das Gericht; Ersatzempfänger zulässig.
    * @key p85/abs1/satz1
    * @key p85/abs1/satz2 -/
def ersatzweg85 (stichtag : Datum) (h : Hindernis85) (fallDes835 : Bool) : Option Ersatz85 :=
  abFassung ⟨2011, 5, 1⟩ stichtag
    (match h, fallDes835 with
     | .identitaetsfeststellungVerweigert, false => ⟨false, .nichtGeregelt, .nichtGeregelt⟩
     | _, _ => ⟨true, .besteht, .besteht⟩)

/-- **§ 85 Abs 2:** Vorgang und Verständigung stehen im Protokoll und in der Beurkundung.
    * @key p85/abs2 -/
def vorgangAngefuehrt85 (stichtag : Datum) (imProtokoll inBeurkundung verstaendigungVermerkt : Bool) : Option Bool :=
  abFassung ⟨2011, 5, 1⟩ stichtag (imProtokoll && inBeurkundung && verstaendigungVermerkt)

/-- Wie das Verlangen gestellt wird (§ 86). -/
inductive Verlangen86 where
  | muendlich | brief | telegramm | telefax | elektronisch
  deriving DecidableEq, Repr

/-- Was für ein nicht mündliches Verlangen gilt. -/
structure FolgeVerlangen86 where
  vertrittProtokollansuchen : Ausgang
  demProtokollBeizuheften : Ausgang
  inBeurkundungAnzufuehren : Ausgang
  deriving DecidableEq, Repr

/-- **§ 86 Abs 1 Satz 2 und Abs 2:** Das Verlangen kann auch brieflich, telegraphisch, per Fax oder elektronisch gestellt werden; dann vertritt das Schreiben (bei elektronischer Zusendung der Papierausdruck) das Protokollansuchen, ist beizuheften und in der Beurkundung anzuführen.
    Für das mündliche Verlangen (§ 83 Abs 2) sagt § 86 nichts.
    * @key p86/abs1/satz2
    * @key p86/abs2 -/
def schriftlichesVerlangen86 (stichtag : Datum) (v : Verlangen86) : Option FolgeVerlangen86 :=
  abFassung ⟨2007, 7, 1⟩ stichtag
    (if v == .muendlich then ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ else ⟨.besteht, .besteht, .besteht⟩)

/-- **§ 86a:** Nachweis der ordnungsgemäßen Bekanntmachung: Ist die Erklärung unter Einhaltung der §§ 83 ff bekannt gemacht, gilt dies als Nachweis. Für den Zugang jeder Erklärung sagt der Paragraph nichts.
    * @key p86a/t1 -/
def bekanntmachungNachweis86a (stichtag : Datum) (unterEinhaltungDer83ff : Wertung) : Option Ausgang :=
  abFassung ⟨1993, 11, 1⟩ stichtag (match unterEinhaltungDer83ff with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-! ## Beispiele -/

theorem no_nachweis_beispiele :
    bekanntmachungNachweis86a ⟨2026, 12, 24⟩ .ja = some .besteht ∧ bekanntmachungNachweis86a ⟨2026, 12, 24⟩ .nein = some .nichtGeregelt ∧ bekanntmachungNachweis86a ⟨2026, 12, 24⟩ .offen = some .offen ∧ bekanntmachungNachweis86a ⟨1993, 10, 31⟩ .ja = none ∧
    berufen83 ⟨2026, 12, 24⟩ true = some .besteht ∧ berufen83 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧ berufen83 ⟨2008, 6, 30⟩ true = none ∧ elektronisch83 ⟨2026, 12, 24⟩ = some .ausgeschlossen ∧ elektronisch83 ⟨2008, 6, 30⟩ = none ∧
    muendlichGehoerig83 ⟨2026, 12, 24⟩ ⟨true, true, true, true⟩ = some true ∧ muendlichGehoerig83 ⟨2026, 12, 24⟩ ⟨false, true, true, true⟩ = some false ∧ muendlichGehoerig83 ⟨2026, 12, 24⟩ ⟨true, false, true, true⟩ = some false ∧
    muendlichGehoerig83 ⟨2026, 12, 24⟩ ⟨true, true, false, true⟩ = some false ∧ muendlichGehoerig83 ⟨2026, 12, 24⟩ ⟨true, true, true, false⟩ = some false ∧ muendlichGehoerig83 ⟨2008, 6, 30⟩ ⟨true, true, true, true⟩ = none ∧
    schriftlicherWeg83 ⟨2026, 12, 24⟩ true true true = some true ∧ schriftlicherWeg83 ⟨2026, 12, 24⟩ true false true = some false ∧ schriftlicherWeg83 ⟨2026, 12, 24⟩ true true false = some false ∧ schriftlicherWeg83 ⟨2026, 12, 24⟩ false false false = some true ∧ schriftlicherWeg83 ⟨2008, 6, 30⟩ false false false = none := by decide

theorem no_antwort_protokoll :
    antwortAufnehmen83 ⟨2026, 12, 24⟩ true true = some .besteht ∧ antwortAufnehmen83 ⟨2026, 12, 24⟩ false true = some .ausgeschlossen ∧ antwortAufnehmen83 ⟨2026, 12, 24⟩ true false = some .ausgeschlossen ∧ antwortAufnehmen83 ⟨2008, 6, 30⟩ true true = none ∧
    beurkundungAn84 ⟨2026, 12, 24⟩ false = some [.ersuchendePartei] ∧ beurkundungAn84 ⟨2026, 12, 24⟩ true = some [.ersuchendePartei, .gegenpartei] ∧ beurkundungAn84 ⟨1993, 10, 31⟩ true = none ∧
    beurkundungVollstaendig84 ⟨2026, 12, 24⟩ ⟨true, true, true, false, false⟩ = some true ∧ beurkundungVollstaendig84 ⟨2026, 12, 24⟩ ⟨false, true, true, false, false⟩ = some false ∧ beurkundungVollstaendig84 ⟨2026, 12, 24⟩ ⟨true, false, true, false, false⟩ = some false ∧
    beurkundungVollstaendig84 ⟨2026, 12, 24⟩ ⟨true, true, false, false, false⟩ = some false ∧ beurkundungVollstaendig84 ⟨2026, 12, 24⟩ ⟨true, true, true, true, false⟩ = some false ∧ beurkundungVollstaendig84 ⟨2026, 12, 24⟩ ⟨true, true, true, true, true⟩ = some true ∧ beurkundungVollstaendig84 ⟨1993, 10, 31⟩ ⟨true, true, true, false, false⟩ = none ∧
    antwortInBeurkundung84 ⟨2026, 12, 24⟩ false = some .ausgeschlossen ∧ antwortInBeurkundung84 ⟨2026, 12, 24⟩ true = some .nichtGeregelt ∧ antwortInBeurkundung84 ⟨1993, 10, 31⟩ true = none ∧
    angaben841a ⟨2026, 12, 24⟩ true true = some (.besteht, .besteht) ∧ angaben841a ⟨2026, 12, 24⟩ true false = some (.besteht, .nichtGeregelt) ∧ angaben841a ⟨2026, 12, 24⟩ false true = some (.nichtGeregelt, .nichtGeregelt) ∧ angaben841a ⟨1993, 10, 31⟩ true true = none ∧
    haftungIdentitaet84 ⟨2026, 12, 24⟩ false = some .ausgeschlossen ∧ haftungIdentitaet84 ⟨2026, 12, 24⟩ true = some .nichtGeregelt ∧ haftungIdentitaet84 ⟨1993, 10, 31⟩ true = none := by decide

theorem no_pflichten_835 :
    offeneAufgaben835 ⟨2026, 12, 24⟩ ⟨true, true, true⟩ [] = some [.hinweisMitVermerk, .identitaetAngeben, .fortsetzungNachFristablauf] ∧
    offeneAufgaben835 ⟨2026, 12, 24⟩ ⟨true, true, true⟩ [.hinweisMitVermerk, .identitaetAngeben] = some [.fortsetzungNachFristablauf] ∧
    offeneAufgaben835 ⟨2026, 12, 24⟩ ⟨false, true, true⟩ [] = some [] ∧ offeneAufgaben835 ⟨2026, 12, 24⟩ ⟨true, false, true⟩ [] = some [] ∧ offeneAufgaben835 ⟨2026, 12, 24⟩ ⟨true, true, false⟩ [] = some [] ∧
    offeneAufgaben835 ⟨2008, 6, 30⟩ ⟨true, true, true⟩ [] = none := by decide

/-- Fristende am Samstag, 3. Oktober 2026: Die Antwort am Montag, 5. Oktober, ist rechtzeitig, außer es ist Gegenteiliges vereinbart. Fristende am Karfreitag, 3. April 2026: am Dienstag nach Ostern offen, am Mittwoch zu spät. -/
theorem no_antwortfrist_beispiele :
    antwortRechtzeitig83 ⟨2026, 9, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 3⟩ false = some .ja ∧ antwortRechtzeitig83 ⟨2026, 9, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 5⟩ false = some .ja ∧
    antwortRechtzeitig83 ⟨2026, 9, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 6⟩ false = some .nein ∧ antwortRechtzeitig83 ⟨2026, 9, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 3⟩ true = some .ja ∧
    antwortRechtzeitig83 ⟨2026, 9, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 5⟩ true = some .nein ∧
    antwortRechtzeitig83 ⟨2026, 9, 1⟩ ⟨2026, 10, 7⟩ ⟨2026, 10, 7⟩ false = some .ja ∧ antwortRechtzeitig83 ⟨2026, 9, 1⟩ ⟨2026, 10, 7⟩ ⟨2026, 10, 8⟩ false = some .nein ∧
    antwortRechtzeitig83 ⟨2026, 3, 1⟩ ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ false = some .offen ∧ antwortRechtzeitig83 ⟨2026, 3, 1⟩ ⟨2026, 4, 3⟩ ⟨2026, 4, 8⟩ false = some .nein ∧
    antwortRechtzeitig83 ⟨2008, 6, 30⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 3⟩ false = none := by decide +kernel

theorem no_ersatzzustellung :
    ersatzweg85 ⟨2026, 12, 24⟩ .nichtAnzutreffen false = some ⟨true, .besteht, .besteht⟩ ∧ ersatzweg85 ⟨2026, 12, 24⟩ .zutrittVerweigert false = some ⟨true, .besteht, .besteht⟩ ∧
    ersatzweg85 ⟨2026, 12, 24⟩ .anhoerungVerweigert false = some ⟨true, .besteht, .besteht⟩ ∧ ersatzweg85 ⟨2026, 12, 24⟩ .identitaetsfeststellungVerweigert true = some ⟨true, .besteht, .besteht⟩ ∧
    ersatzweg85 ⟨2026, 12, 24⟩ .identitaetsfeststellungVerweigert false = some ⟨false, .nichtGeregelt, .nichtGeregelt⟩ ∧ ersatzweg85 ⟨2011, 4, 30⟩ .nichtAnzutreffen false = none ∧
    vorgangAngefuehrt85 ⟨2026, 12, 24⟩ true true true = some true ∧ vorgangAngefuehrt85 ⟨2026, 12, 24⟩ false true true = some false ∧ vorgangAngefuehrt85 ⟨2026, 12, 24⟩ true false true = some false ∧ vorgangAngefuehrt85 ⟨2026, 12, 24⟩ true true false = some false ∧ vorgangAngefuehrt85 ⟨2011, 4, 30⟩ true true true = none ∧
    schriftlichesVerlangen86 ⟨2026, 12, 24⟩ .brief = some ⟨.besteht, .besteht, .besteht⟩ ∧ schriftlichesVerlangen86 ⟨2026, 12, 24⟩ .telegramm = some ⟨.besteht, .besteht, .besteht⟩ ∧
    schriftlichesVerlangen86 ⟨2026, 12, 24⟩ .telefax = some ⟨.besteht, .besteht, .besteht⟩ ∧ schriftlichesVerlangen86 ⟨2026, 12, 24⟩ .elektronisch = some ⟨.besteht, .besteht, .besteht⟩ ∧
    schriftlichesVerlangen86 ⟨2026, 12, 24⟩ .muendlich = some ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧ schriftlichesVerlangen86 ⟨2007, 6, 30⟩ .brief = none := by decide

/-! Am ersten Tag der jeweiligen Fassung wird schon geantwortet. -/

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn1_Bekanntmachung :
    berufen83 ⟨2008, 7, 1⟩ true = some .besteht ∧
    elektronisch83 ⟨2008, 7, 1⟩ = some .ausgeschlossen ∧
    muendlichGehoerig83 ⟨2008, 7, 1⟩ ⟨true, true, true, true⟩ = some true ∧
    antwortAufnehmen83 ⟨2008, 7, 1⟩ true true = some .besteht := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn2_Bekanntmachung :
    offeneAufgaben835 ⟨2008, 7, 1⟩ ⟨true, true, true⟩ [.hinweisMitVermerk, .identitaetAngeben, .fortsetzungNachFristablauf] = some [] ∧
    antwortRechtzeitig83 ⟨2008, 7, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 3⟩ false = some .ja ∧
    schriftlicherWeg83 ⟨2008, 7, 1⟩ true true true = some true ∧
    beurkundungAn84 ⟨1993, 11, 1⟩ false = some [.ersuchendePartei] := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn3_Bekanntmachung :
    beurkundungVollstaendig84 ⟨1993, 11, 1⟩ ⟨true, true, true, false, false⟩ = some true ∧
    antwortInBeurkundung84 ⟨1993, 11, 1⟩ false = some .ausgeschlossen ∧
    angaben841a ⟨1993, 11, 1⟩ true true = some (.besteht, .besteht) ∧
    haftungIdentitaet84 ⟨1993, 11, 1⟩ false = some .ausgeschlossen := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn4_Bekanntmachung :
    ersatzweg85 ⟨2011, 5, 1⟩ .nichtAnzutreffen false = some ⟨true, .besteht, .besteht⟩ ∧
    vorgangAngefuehrt85 ⟨2011, 5, 1⟩ true true true = some true ∧
    schriftlichesVerlangen86 ⟨2007, 7, 1⟩ .brief = some ⟨.besteht, .besteht, .besteht⟩ ∧
    bekanntmachungNachweis86a ⟨1993, 11, 1⟩ .ja = some .besteht := by decide

end AustrianLawLean.NO.Bekanntmachung
