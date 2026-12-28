import AustrianLawLean.StVO.Einsatzfahrzeug

/-!
# Blaulicht, Folgetonhorn und Hupe: wer sie am Auto haben darf (§§ 20, 22 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 20 (`NOR40238345`), § 22 (`NOR40180849`). Hier stehen die Regeln über Blaulicht und Töne. Andere Zusatzlichter behandelt `KFG.Zusatzlichter`.

* **Ohne Bewilligung** haben Blaulicht: Polizei, Feuerwehr, Rettung von Bund, Land und Gemeinde, die großen Rettungsorganisationen und einige Behörden.
* **Mit Bewilligung** des Landeshauptmanns bekommen es andere, etwa Ärzte im Bereitschaftsdienst, Tierärzte und Hebammen für Hausgeburten. Drei Dinge müssen zusammenkommen: ein Zweck aus der Liste, öffentliches Interesse und keine Bedenken für die Sicherheit.
* **Kein Ermessen:** Liegen alle drei vor, muss die Behörde bewilligen.
* **Ohne Bewilligung** darf es niemand sonst haben, auch kein ausgeschaltetes. Bei der Feuerwehr gibt es die Bewilligung nur für Autos, die ausschließlich oder vorwiegend für die Feuerwehr bestimmt sind.
* **Fällt der Grund weg,** wird die Bewilligung widerrufen, und das Blaulicht muss herunter.
* **Folgetonhorn** folgt denselben Regeln. Postbusse dürfen das Posthorn haben.
* **Hupe:** Jedes Kraftfahrzeug braucht eine. Sie darf nicht auf- und abschwellen und nicht schrill sein. Eine Glocke ist nur beim Moped erlaubt.
* **Seit wann:** § 20 gilt in dieser Fassung seit 1. November 2021, § 22 seit 9. Juni 2016. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §20` 70 Treffer, `§22` 23, OGH 3 und 0, VfGH 1 und 0, alle gelesen.

* **VwGH Ro 2014/11/0068, 21. 8. 2014**: Sind die drei Voraussetzungen erfüllt, ist die Bewilligung zu erteilen (`ECLI:AT:VWGH:2014:RO2014110068.J02`). Öffentliches Interesse besteht nur, wenn das Fahrzeug häufig und nicht nur ausnahmsweise bei Gefahr im Verzug fährt (`ECLI:AT:VWGH:2014:RO2014110068.J09`).
* **VwGH Ro 2016/11/0009, 17. 10. 2018** (`ECLI:AT:VWGH:2018:RO2016110009.J04`): Ob der Antragsteller vertrauenswürdig ist, zählt nicht zu den Voraussetzungen.
* **VwGH Ro 2016/11/0021, 26. 1. 2017** (`ECLI:AT:VWGH:2017:RO2016110021.J05`): Kommt der Notarzt nicht rechtzeitig, darf das Gericht annehmen, dass für den Ort kein Rettungsdienst mit Arzt zur Verfügung steht.
* **VwGH Ra 2023/11/0098, 17. 12. 2024** (`ECLI:AT:VWGH:2024:RA2023110098.L07`): Transporte von Blut, Organen oder Notfallgeräten sind nicht von vornherein ausgeschlossen. Anders noch VwGH 98/11/0123, 24. 3. 1999 (`ECLI:AT:VWGH:1999:1998110123.X01`).
* **VwGH Ra 2025/11/0157, 13. 5. 2026** (`ECLI:AT:VWGH:2026:RA2025110157.L09`): Ein Arzt kann die Bewilligung auch für mehrere Fahrzeuge bekommen.
* **LVwG Steiermark 14. 6. 2019, LVwG 30.13-960/2019** (`ECLI:AT:LVWGST:2019:LVwG.30.13.960.2019`): Ein Kommandantenwagen, der ausschließlich oder vorwiegend für die Feuerwehr bestimmt, aber kein Feuerwehrfahrzeug ist, braucht die Bewilligung.
* **VwGH Ra 2020/02/0039, 4. 3. 2020** (`ECLI:AT:VWGH:2020:RA2020020039.L02`): Ob ein Blaulicht auf dem Armaturenbrett »angebracht« ist, hängt vom Einzelfall ab.

## Zweifel

* **Große Rettungsorganisationen:** Im Gesetz steht nach der Aufzählung „die für dringende Einsätze im Rettungsdienst“ verwendet werden. Ob das auch für die Fahrzeuge der Organisationen selbst gilt oder nur für Berg-, Höhlen- und Wasserrettung, ist nicht klar. Bei ihren Autos ohne dringende Einsätze bleibt das Ergebnis `offen`.
* **Vorwiegend für die Feuerwehr:** Eine Zahl nennt das Gesetz nicht. Dass ein privat genutztes Auto das in der Regel nicht erfüllt, ist eine Folgerung aus dem Wortlaut. Eingabe des Modells.
* **Öffentliches Interesse, Bedenken und verkehrsreiches Gebiet** sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10011384/p20/abs5/s1/satz2: Die Bewilligung kann für mehrere Fahrzeuge der Institution gelten.
* @nicht-modelliert 10011384/p20/abs6/satz1: Welche Auflagen und Beschränkungen die Behörde vorschreibt.
* @nicht-modelliert 10011384/p20/abs6/satz2: Ermächtigung für eine Verordnung.
* @nicht-modelliert 10011384/p20/abs6/satz3: Inhalt dieser Verordnung.
* @nicht-modelliert 10011384/p22/abs1/satz2: Die Hupe muss auch bei stehendem Motor gehen.
* @nicht-modelliert 10011384/p22/abs1/satz6: Hinweis des RIS auf aufgehobene Absätze.
* Wann das Blaulicht eingeschaltet werden darf. Das regelt § 26 StVO, siehe `StVO.Einsatzfahrzeug`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 20, 22 KFG: Blaulicht ohne und mit Bewilligung (Ärzte, Tierärzte, Hebammen), Widerruf, Folgetonhorn, Posthorn, Hupe | `blaulicht_ohne_bewilligung`, `blaulicht_bewilligung`, `blaulicht_privat`, `hupe_klang`

namespace AustrianLawLean.KFG.Blaulicht

open Grundlagen.Wertung (Wertung)

/-- Wessen Fahrzeug es ist und wofür es fährt. -/
inductive Halter where
  /-- lit a: Polizei und andere öffentliche Sicherheit. -/
  | sicherheitsdienst
  /-- lit b: militärischer Eigenschutz, Entminungsdienst. -/
  | militaerschutzEntminung
  /-- lit c: Amt für Betrugsbekämpfung, Zollamt Österreich. -/
  | betrugsbekaempfungZoll
  /-- lit d: Feuerwehr. -/
  | feuerwehr
  /-- lit e: Rettungsdienst einer Gebietskörperschaft. -/
  | rettungGebietskoerperschaft
  /-- lit f: im Sanitätergesetz namentlich genannte Rettungsorganisation. `einsatzzweck`: Das Fahrzeug wird für dringende Einsätze im Rettungsdienst, bei Großschadensereignissen oder zur Katastrophenhilfe verwendet; einer der drei Zwecke genügt. -/
  | rettungsorganisation (einsatzzweck : Bool)
  /-- lit f: Berg-, Höhlen- oder Wasserrettung. `einsatzzweck`: einer derselben drei Zwecke. -/
  | bergHoehlenWasserrettung (einsatzzweck : Bool)
  /-- lit g: beeidetes Straßenaufsichtsorgan als Begleitung eines Sondertransports. `auflage`: Der Bescheid schreibt Blaulicht vor. -/
  | transportbegleitung (auflage waehrendBegleitung : Bool)
  /-- lit h: Justizwache. -/
  | strafvollzug
  /-- lit i: Notfallmanagement der Bahn (Einsatzleiter, Streife nach Buntmetalldiebstahl). -/
  | bahnNotfall
  /-- lit j: Sicherheitsuntersuchungsstelle auf der Fahrt zum Unfallort. -/
  | unfalluntersuchung
  /-- lit k: Fernmeldebehörde bei dringenden Einsätzen. -/
  | fernmeldebehoerde
  /-- Alle anderen, auch Private. -/
  | andere
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 4: Darf am Fahrzeug ohne Bewilligung Blaulicht angebracht sein?
    * @key 10011384/p20/abs1/z4/satz1
    * @key 10011384/p20/abs1/z4/lita
    * @key 10011384/p20/abs1/z4/litb
    * @key 10011384/p20/abs1/z4/litc
    * @key 10011384/p20/abs1/z4/litd
    * @key 10011384/p20/abs1/z4/lite
    * @key 10011384/p20/abs1/z4/litf
    * @key 10011384/p20/abs1/z4/litg
    * @key 10011384/p20/abs1/z4/lith
    * @key 10011384/p20/abs1/z4/liti/satz1
    * @key 10011384/p20/abs1/z4/liti/strich1
    * @key 10011384/p20/abs1/z4/liti/strich2
    * @key 10011384/p20/abs1/z4/litj
    * @key 10011384/p20/abs1/z4/litk -/
def ohneBewilligung : Halter → Wertung
  | .rettungsorganisation zweck => if zweck then .ja else .offen
  | .bergHoehlenWasserrettung zweck => Wertung.ofBool zweck
  | .transportbegleitung auflage waehrend => Wertung.ofBool (auflage && waehrend)
  | .andere => .nein
  | _ => .ja

/-! ### Mit Bewilligung -/

/-- Zwecke, für die der Landeshauptmann Blaulicht bewilligen darf (Abs 5). `verkehrsreich`: verkehrsreiches Gebiet. -/
inductive Zweck where
  /-- lit a. `vorwiegend`: Das Fahrzeug ist ausschließlich oder vorwiegend für die Feuerwehr bestimmt. Diese Worte stehen nur bei der Feuerwehr. -/
  | feuerwehr (vorwiegend : Wertung)
  /-- lit b. -/
  | oeffentlicherHilfsdienst
  /-- lit c. -/
  | rettungsdienst
  /-- lit d: Bereitschaftsdienst von Gebietskörperschaft, Ärztekammer oder Sozialversicherung. -/
  | aerztlicherBereitschaftsdienst
  /-- lit e: Arzt für dringende Hilfe. `keinDienst`: weder Rettung mit Arzt noch Bereitschaftsdienst steht zur Verfügung. -/
  | arzt (verkehrsreich keinDienst : Wertung)
  /-- lit f: Hilfe bei Unfällen mit gefährlichen Gütern. -/
  | gefahrgutunfall
  /-- lit g: Tierarzt für dringende Hilfe. `keinDienst`: keine Rettung mit Tierarzt. -/
  | tierarzt (verkehrsreich keinDienst : Wertung)
  /-- lit h: Facharzt in Rufbereitschaft eines Krankenhauses. -/
  | facharztRufbereitschaft (verkehrsreich : Wertung)
  /-- lit i: frei praktizierende Hebamme mit Berechtigung für Hausgeburten. -/
  | hebamme
  /-- lit i: Facharzt für Geburtshilfe, der wirklich Hausgeburten macht. -/
  | geburtshelfer (machtHausgeburten : Bool)
  /-- lit j: dringende Entstörung des Behördenfunks im Auftrag. -/
  | behoerdenfunk
  /-- Kein Zweck aus der Liste. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 20 Abs 5 lit a bis j: Fällt der Zweck unter die Liste?
    * @key 10011384/p20/abs5/lita
    * @key 10011384/p20/abs5/litb
    * @key 10011384/p20/abs5/litc
    * @key 10011384/p20/abs5/litd
    * @key 10011384/p20/abs5/lite
    * @key 10011384/p20/abs5/litf
    * @key 10011384/p20/abs5/litg
    * @key 10011384/p20/abs5/lith
    * @key 10011384/p20/abs5/liti
    * @key 10011384/p20/abs5/litj -/
def zweckAusListe : Zweck → Wertung
  | .arzt v k | .tierarzt v k => Wertung.und v k
  | .facharztRufbereitschaft v | .feuerwehr v => v
  | .geburtshelfer h => Wertung.ofBool h
  | .anderer => .nein
  | _ => .ja

/-- § 20 Abs 5: Ist das Blaulicht zu bewilligen? Zweck aus der Liste, öffentliches Interesse und keine Bedenken für die Sicherheit. `ja` heißt: Die Behörde muss bewilligen (VwGH Ro 2014/11/0068). `nein` heißt: Sie darf nicht.
    * @key 10011384/p20/abs5/satz1 -/
def bewilligen (z : Zweck) (oeffentlichesInteresse bedenken : Wertung) : Wertung := Wertung.und (zweckAusListe z) (Wertung.und oeffentlichesInteresse (Wertung.nicht bedenken))

/-- Welche Kammer vor der Entscheidung zu fragen ist. -/
inductive Kammer where
  | aerztekammer
  | tieraerztekammer
  deriving DecidableEq, Repr

/-- § 20 Abs 5 lit e und g: Welche Stellungnahme muss die Behörde einholen? -/
def stellungnahme : Zweck → Option Kammer
  | .arzt _ _ => some .aerztekammer
  | .tierarzt _ _ => some .tieraerztekammer
  | _ => none

/-- § 20 Abs 5 letzte Sätze: Geht die Bewilligung an die Institution statt an den Arzt? Beim ärztlichen Bereitschaftsdienst und bei der Rufbereitschaft. Autos für den Rettungsdienst (lit c) sind ausgenommen.
    * @key 10011384/p20/abs5/s1/satz1 -/
def anInstitution (z : Zweck) (autoFuerRettungsdienst : Bool) : Bool :=
  (match z with | .aerztlicherBereitschaftsdienst | .facharztRufbereitschaft _ => true | _ => false) && !autoFuerRettungsdienst

/-- § 20 Abs 5 letzter Satz: Darf das bewilligte Blaulicht gerade am Auto sein, wenn die Institution die Bewilligung hat? Nur am Auto, das wirklich für den Dienst eingesetzt ist, nur im Dienst und nur auf Einsatzfahrten.
    * @key 10011384/p20/abs5/s1/satz3 -/
def imDienstAngebracht (autoImEinsatz imBereitschaftsdienst einsatzfahrt : Bool) : Bool := autoImEinsatz && imBereitschaftsdienst && einsatzfahrt

/-- § 20 Abs 6a: Muss das Blaulicht entfernt werden? Wenn die Voraussetzungen der Bewilligung wegfallen oder das Fahrzeug nicht mehr von einer berechtigten Stelle verwendet wird. `jetzt`: Wie die Voraussetzungen heute zu beurteilen sind.
    * @key 10011384/p20/abs6a/satz1
    * @key 10011384/p20/abs6a/satz2
    * @key 10011384/p20/abs6a/satz3 -/
def entfernen (jetzt : Wertung) : Wertung := Wertung.nicht jetzt

/-- § 20 Abs 1 Z 4, Abs 5 und Abs 7 Satz 5: Darf Blaulicht am Fahrzeug angebracht sein? Kraft Gesetzes oder mit aufrechter Bewilligung, sonst nicht.
    * @key 10011384/p20/abs7/satz5 -/
def blaulichtErlaubt (h : Halter) (bewilligung : Bool) : Wertung := Wertung.oder (ohneBewilligung h) (Wertung.ofBool bewilligung)

/-! ### Folgetonhorn, Posthorn, Hupe (§ 22) -/

/-- Klang einer Warnvorrichtung. -/
structure Klang where
  gutWahrnehmbar : Bool
  aufUndAbschwellend : Bool
  schrill : Bool
  /-- Hörbar auch, während die Lichthupe betätigt wird. -/
  mitLichthupe : Bool
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Satz 3: Ist der Klang vorschriftsgemäß?
    * @key 10011384/p22/abs1/satz3 -/
def klangRichtig (k : Klang) : Bool := k.gutWahrnehmbar && !k.aufUndAbschwellend && !k.schrill && k.mitLichthupe

/-- § 22 Abs 1 Satz 1: Ist eine Hupe vorhanden, die man mit beiden Händen am Lenkrad betätigen kann?
    * @key 10011384/p22/abs1/satz1 -/
def hupeVorhanden (anzahl : Nat) (mitHaendenAmLenkrad : Bool) : Bool := decide (1 ≤ anzahl) && mitHaendenAmLenkrad

/-- Andere Schallgeber. -/
inductive Schallgeber where
  | glocke
  | gong
  | ratsche
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Satz 4 und 5: Darf das Gerät am Fahrzeug sein? Nur die Glocke, und nur am Moped.
    * @key 10011384/p22/abs1/satz4
    * @key 10011384/p22/abs1/satz5 -/
def schallgeberErlaubt (moped : Bool) (s : Schallgeber) : Bool := moped && s == .glocke

/-- Mehrere verschieden hohe Töne hintereinander. -/
inductive Tonfolge where
  /-- Folgetonhorn der Einsatzfahrzeuge. -/
  | folgetonhorn
  /-- Posthorn (a-fis-a-d). -/
  | posthorn
  deriving DecidableEq, Repr

/-- § 22 Abs 4 bis 6: Darf eine Tonfolge angebracht sein? Der Klang muss sonst passen. Mit Bewilligung (Abs 4) geht jede. Ohne Bewilligung das Folgetonhorn nur an Fahrzeugen, die ohne Bewilligung Blaulicht haben dürfen und auch haben, das Posthorn nur an Omnibussen der Post.
    * @key 10011384/p22/abs4/satz1
    * @key 10011384/p22/abs4/satz2
    * @key 10011384/p22/abs5
    * @key 10011384/p22/abs6 -/
def tonfolgeErlaubt (t : Tonfolge) (h : Halter) (blaulichtAngebracht postbus bewilligung klang : Bool) : Wertung :=
  if !klang then .nein else if bewilligung then .ja else
  match t with
  | .folgetonhorn => Wertung.und (ohneBewilligung h) (Wertung.ofBool blaulichtAngebracht)
  | .posthorn => Wertung.ofBool postbus

/-- § 22 Abs 4 Satz 3: Ist das Folgetonhorn zu bewilligen? Dieselben Voraussetzungen wie beim Blaulicht, dazu der richtige Klang.
    * @key 10011384/p22/abs4/satz3 -/
def folgetonhornBewilligen (z : Zweck) (oeffentlichesInteresse bedenken : Wertung) (klang : Bool) : Wertung := Wertung.und (bewilligen z oeffentlichesInteresse bedenken) (Wertung.ofBool klang)

/-! ### Sätze -/

/-- **Ohne Bewilligung:** Feuerwehr und Polizei immer, Bergrettung für Rettung, Großschaden und Katastrophenhilfe, Transportbegleitung nur mit Auflage und nur während der Begleitung, Private nie. -/
theorem blaulicht_ohne_bewilligung :
    [Halter.sicherheitsdienst, .militaerschutzEntminung, .betrugsbekaempfungZoll, .feuerwehr, .rettungGebietskoerperschaft, .strafvollzug, .bahnNotfall, .unfalluntersuchung, .fernmeldebehoerde].all (fun h => ohneBewilligung h == .ja) = true ∧
    ohneBewilligung (.rettungsorganisation true) = .ja ∧ ohneBewilligung (.rettungsorganisation false) = .offen ∧ ohneBewilligung (.bergHoehlenWasserrettung true) = .ja ∧ ohneBewilligung (.bergHoehlenWasserrettung false) = .nein ∧
    ohneBewilligung (.transportbegleitung true true) = .ja ∧ ohneBewilligung (.transportbegleitung false true) = .nein ∧ ohneBewilligung (.transportbegleitung true false) = .nein ∧ ohneBewilligung .andere = .nein := by decide

/-- **Bewilligung:** nur bei Zweck aus der Liste, öffentlichem Interesse und ohne Bedenken. Fehlt eines, darf die Behörde nicht bewilligen. Ein Auto, das nur nebenbei der Feuerwehr dient, bekommt keine. -/
theorem blaulicht_bewilligung :
    bewilligen .hebamme .ja .nein = .ja ∧ bewilligen .hebamme .nein .nein = .nein ∧ bewilligen .hebamme .ja .ja = .nein ∧ bewilligen .hebamme .offen .nein = .offen ∧ bewilligen .anderer .ja .nein = .nein ∧
    bewilligen (.feuerwehr .nein) .ja .nein = .nein ∧ bewilligen (.feuerwehr .offen) .ja .nein = .offen ∧
    [Zweck.feuerwehr .ja, .oeffentlicherHilfsdienst, .rettungsdienst, .aerztlicherBereitschaftsdienst, .gefahrgutunfall, .behoerdenfunk, .geburtshelfer true].all (fun z => bewilligen z .ja .nein == .ja) = true ∧ bewilligen (.geburtshelfer false) .ja .nein = .nein := by decide

/-- **Ärzte und Tierärzte:** nur in verkehrsreichen Gebieten ohne eigenen Rettungsdienst. Vorher ist ihre Kammer zu fragen. -/
theorem blaulicht_aerzte :
    bewilligen (.arzt .ja .ja) .ja .nein = .ja ∧ bewilligen (.arzt .ja .nein) .ja .nein = .nein ∧ bewilligen (.arzt .nein .ja) .ja .nein = .nein ∧ bewilligen (.arzt .ja .offen) .ja .nein = .offen ∧
    bewilligen (.tierarzt .ja .ja) .ja .nein = .ja ∧ bewilligen (.tierarzt .ja .nein) .ja .nein = .nein ∧ bewilligen (.facharztRufbereitschaft .ja) .ja .nein = .ja ∧ bewilligen (.facharztRufbereitschaft .nein) .ja .nein = .nein ∧
    stellungnahme (.arzt .ja .ja) = some .aerztekammer ∧ stellungnahme (.tierarzt .ja .ja) = some .tieraerztekammer ∧ stellungnahme .hebamme = none := by decide

/-- **Bereitschaftsdienst:** Die Bewilligung bekommt die Institution. Das Blaulicht darf nur im Dienst und auf Einsatzfahrten am Auto sein. -/
theorem blaulicht_bereitschaftsdienst :
    anInstitution .aerztlicherBereitschaftsdienst false = true ∧ anInstitution (.facharztRufbereitschaft .ja) false = true ∧ anInstitution .aerztlicherBereitschaftsdienst true = false ∧ anInstitution (.arzt .ja .ja) false = false ∧
    imDienstAngebracht true true true = true ∧ imDienstAngebracht false true true = false ∧ imDienstAngebracht true false true = false ∧ imDienstAngebracht true true false = false := by decide

/-- **Privat:** Ohne Bewilligung ist Blaulicht am eigenen Auto verboten. Fällt der Grund weg, muss es herunter. -/
theorem blaulicht_privat :
    blaulichtErlaubt .andere false = .nein ∧ blaulichtErlaubt .andere true = .ja ∧ blaulichtErlaubt .feuerwehr false = .ja ∧ blaulichtErlaubt (.rettungsorganisation false) false = .offen ∧
    entfernen (bewilligen .hebamme .ja .nein) = .nein ∧ entfernen (bewilligen .anderer .ja .nein) = .ja ∧ entfernen (ohneBewilligung .andere) = .ja := by decide

/-- **Töne:** Folgetonhorn ohne Bewilligung nur, wo auch Blaulicht ohne Bewilligung erlaubt und angebracht ist. Posthorn am Postbus. -/
theorem folgetonhorn_posthorn :
    tonfolgeErlaubt .folgetonhorn .feuerwehr true false false true = .ja ∧ tonfolgeErlaubt .folgetonhorn .feuerwehr false false false true = .nein ∧ tonfolgeErlaubt .folgetonhorn .feuerwehr true false false false = .nein ∧ tonfolgeErlaubt .folgetonhorn .andere true false false true = .nein ∧
    tonfolgeErlaubt .folgetonhorn .andere false false true true = .ja ∧ tonfolgeErlaubt .folgetonhorn .andere true true false true = .nein ∧ tonfolgeErlaubt .posthorn .andere false true false true = .ja ∧ tonfolgeErlaubt .posthorn .feuerwehr true false false true = .nein ∧
    folgetonhornBewilligen .hebamme .ja .nein true = .ja ∧ folgetonhornBewilligen .hebamme .ja .nein false = .nein ∧ folgetonhornBewilligen .anderer .ja .nein true = .nein := by decide

/-- **Hupe:** gleichmäßig, gut hörbar und nicht schrill. Eine Glocke ist nur am Moped erlaubt, Gong und Ratsche nie. -/
theorem hupe_klang :
    klangRichtig ⟨true, false, false, true⟩ = true ∧ klangRichtig ⟨false, false, false, true⟩ = false ∧ klangRichtig ⟨true, true, false, true⟩ = false ∧ klangRichtig ⟨true, false, true, true⟩ = false ∧ klangRichtig ⟨true, false, false, false⟩ = false ∧
    hupeVorhanden 1 true = true ∧ hupeVorhanden 0 true = false ∧ hupeVorhanden 1 false = false ∧
    schallgeberErlaubt true .glocke = true ∧ schallgeberErlaubt false .glocke = false ∧ schallgeberErlaubt true .gong = false ∧ schallgeberErlaubt true .ratsche = false := by decide

end AustrianLawLean.KFG.Blaulicht
