import AustrianLawLean.AussStrG.Durchsetzung
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Beweismittel im Prozess um Kartellschäden (§§ 37j bis 37m KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 37j (`NOR40192525`), § 37k (`NOR40192526`), § 37l (`NOR40192527`), § 37m (`NOR40192528`).

* **Zuerst klagen, dann Einsicht:** Wer durch ein Kartell geschädigt wurde, weiß oft wenig. Die Klage darf deshalb knapper sein als sonst. Erst im Prozess kann das Gericht der anderen Seite oder Dritten auftragen, Beweismittel offenzulegen.
* **Vertrauliches ist kein Hindernis,** das Gericht muss es aber schützen.
* **Zwei Listen für Akten der Wettbewerbsbehörde:** Manches darf erst nach dem Ende ihres Verfahrens offengelegt werden („graue Liste“). Kronzeugenerklärungen und Vergleichsausführungen nie („schwarze Liste“). Unterlagen, die es unabhängig vom Verfahren gibt, sind nicht gesperrt.
* **Wer Beweise verschwinden lässt oder verbotene Beweismittel benutzt,** zahlt bis zu 100.000 Euro.

Auch § 37a Abs 3 (`NOR40236044`) und § 39 Abs 2 Satz 3 (`NOR40236045`) werden hier gerechnet; die übrigen Stellen dieser Paragrafen stehen in `KartG.Schadenersatz` und `KartG.Gerichtsverfahren`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 37j bis 37m (Justiz, VwGH, VfGH). 8 Ob 66/24z, 16 Ok 1/22s, 16 Ok 1/23t, 3 Ob 76/26m und OLG Linz 4 R 139/24z sind im Volltext gelesen. Zu §§ 37l und 37m ist keine Entscheidung bekannt.

* **OGH RS0135243** (8 Ob 66/24z): Ein Geschädigter »muss daher die Schadenersatzklage einbringen, bevor er Anträge auf Offenlegung nach § 37j KartG stellen kann«. Eine eigene Klage auf Rechnungslegung trägt § 37j nicht.
* **OGH 8 Ob 66/24z:** Der OGH lässt offen, »ob § 37j Abs 1 KartG die diesbezüglichen Anforderungen auch für die Behauptung des Wettbewerbsverstoßes an sich reduziert«.
* **OGH 16 Ok 1/22s:** §§ 37j und 37k gelten für jeden Prozess, der nach dem 26. Dezember 2016 begonnen wurde, auch wenn der Schaden älter ist.
* **OGH 16 Ok 1/23t:** Eine Gesellschaft, die noch nicht geklagt hatte, wollte den Akt des Kartellgerichts sehen. Sie war in der veröffentlichten Bußgeldentscheidung als Geschädigte genannt. Dass dort nicht stand, durch welche Absprache, zeigt nach dem OGH nicht, warum sie nicht nach § 37j Abs 1 klagen könnte.
* **OLG Linz 4 R 139/24z:** Das Gericht hielt den Schutz nach § 37j Abs 6 auch für möglich, wenn eine Partei vertrauliche Daten von sich aus vorlegt. Den Geschädigten kann ein Sachverständiger dann statt der Daten eine Zusammenfassung geben. Der OGH (3 Ob 76/26m) durfte das nicht mehr prüfen.

**Materialien** (Auslegungshilfe): ErläutRV 1522 BlgNR XXV. GP zu §§ 37j bis 37m; zu § 37a Abs 3: ErläutRV 951 BlgNR XXVII. GP.

## Befunde

* **Ohne Klage keine Offenlegung** (`kartg_beweismittel_offenlegung`).
* **Die Angst vor einer Klage zählt nicht** (`kartg_beweismittel_abwaegung`): Dieses Interesse hat das Gericht nicht zu beachten.
* **Gewonnen gleich, verloren später** (`kartg_beweismittel_anfechtung`): Wer offenlegen muss, kann sich sofort wehren. Wer mit dem Antrag scheitert, erst mit dem Urteil.
* **Eine E-Mail aus der Hausdurchsuchung ist nicht gesperrt** (`kartg_beweismittel_listen`), eine Kronzeugenerklärung bleibt es auch nach dem Ende des Verfahrens.
* **Einfach nicht vorlegen kostet keine Ordnungsstrafe** (`kartg_beweismittel_ordnungsstrafe`). Dafür gibt es Zwangsmittel, die sich wiederholen lassen.

## Auslegung

* **§ 37j Abs 2:** Das Gericht „kann“ die Offenlegung auftragen; `besteht` heißt, dass es das darf. Fehlt eine der Bedingungen, darf es das nach § 37j nicht. Die Regeln der ZPO zur Vorlage von Urkunden (§§ 303 ff ZPO) gelten daneben weiter (Erläuterungen).
* **§ 37j Abs 6:** Die Maßnahmen sind Beispiele („insbesondere“); andere sind möglich, wenn sie wirksam sind. Den Parteien und ihren Vertretern darf die Kenntnis nicht nach Z 3 genommen werden.
* **§ 37k Abs 2 Satz 2:** Die Wettbewerbsbehörde ist zu hören, wenn Unterlagen aus ihrem Akt verlangt werden. Bei unabhängig vorliegenden Unterlagen gilt das nur, wenn sie von der Behörde selbst kommen sollen (Erläuterungen).
* **§ 37k Abs 5 und 6 außerhalb eines Ersatzprozesses:** § 37a Abs 3 erstreckt das Verbot seit 10. September 2021 auf alle gerichtlichen Verfahren. Was jemand nur durch Akteneinsicht hat, darf nach Abs 6 „nur“ er selbst und nur in einem Verfahren über Ersatzansprüche verwenden. In einem anderen Verfahren ist es also auch ihm verboten. Für die Zeit davor ist das ganze Verbot außerhalb von Ersatzprozessen `offen`; die Erläuterungen nennen die neue Regel eine „Klarstellung“.
* **Verteidigung im eigenen Kartellverfahren:** Wer dort belangt wird, darf benutzen, was er im Akt sieht; die Erläuterungen halten das für selbstverständlich. Dasselbe gilt seit 10. September 2021 im Streit darüber, wer von mehreren welchen Teil einer gemeinsamen Geldbuße trägt, für Kronzeugenerklärungen und Vergleichsausführungen (§ 39 Abs 2 Satz 3). Andere Unterlagen aus dem Akt nennt dieser Satz nicht; ob sie erst recht erlaubt sind, ist `offen`.
* **§ 37m:** Das Gericht „hat“ die Strafe zu verhängen; die Höhe bis 100.000 Euro bestimmt es.

## Zeitlicher Bereich

* §§ 37j bis 37m gelten für Verfahren, deren erster Schriftsatz ab 27. Dezember 2016 eingebracht wurde, sonst `none`. Ordnungsstrafen gibt es nur für ein Verhalten ab 1. Mai 2017 (§ 86 Abs 9).

## Nicht modelliert

* @nicht-modelliert p37j/abs2/satz2: Dritte können vernommen werden, ob sie das Beweismittel noch haben (§ 307 Abs 1 ZPO); keine eigene Bedingung.
* @nicht-modelliert p37j/abs7/satz2: Ablauf; das Gericht entscheidet nach der Durchsicht mit derselben Abwägung wie nach Abs 2 (Erläuterungen).
* @nicht-modelliert p37k/abs2/satz1: Zwei weitere Gesichtspunkte der Abwägung; das Ergebnis der Abwägung ist eine Eingabe.
* Ob die Klage plausibel und die Offenlegung verhältnismäßig ist.
* Die Beweiswürdigung, wenn eine Partei nicht vorlegt (§ 307 Abs 2 ZPO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37a Abs 3, 37j bis 37m KartG, OGH RS0135243, 8 Ob 66/24z, 16 Ok 1/22s, 16 Ok 1/23t, OLG Linz 4 R 139/24z (Offenlegung von Beweismitteln im Kartellschadenersatzprozess, Akten der Wettbewerbsbehörde, graue und schwarze Liste, Ordnungsstrafen) | `kartg_beweismittel_klage`, `kartg_beweismittel_offenlegung`, `kartg_beweismittel_abwaegung`, `kartg_beweismittel_schutz`, `kartg_beweismittel_nur_gericht`, `kartg_beweismittel_anfechtung`, `kartg_beweismittel_durchsetzung`, `kartg_beweismittel_listen`, `kartg_beweismittel_behoerde`, `kartg_beweismittel_verwendung`, `kartg_beweismittel_eigenes_verfahren`, `kartg_beweismittel_pruefung`, `kartg_beweismittel_amtshilfe`, `kartg_beweismittel_ordnungsstrafe`

namespace AustrianLawLean.KartG.SchadenBeweismittel

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AussStrG.Durchsetzung (Zwangsmittel79 Pflichtart79 zwangsmittelZulaessig79)

/-! ## Die Klage (§ 37j Abs 1) -/

/-- § 37j Abs 1: Steht genug in der Klage? `zugaenglichesEnthalten`: Sie enthält, was der Kläger mit zumutbarem Aufwand wissen und belegen kann. `plausibel`: Das macht einen Ersatzanspruch ausreichend plausibel. `none`: Klage vor dem 27. Dezember 2016.
    * @key p37j/abs1 -/
def klageGenuegt (klage : KalenderTag) (zugaenglichesEnthalten plausibel : Wertung) : Option Wertung :=
  if klage.val.lt (kt 2016 12 27).val then none else some (und zugaenglichesEnthalten plausibel)

/-- Wer alles vorbringt, was für ihn zumutbar zugänglich ist, und damit einen Schaden plausibel macht, hat genug behauptet. Wer etwas weglässt, das er leicht finden könnte, kann sich darauf nicht berufen. -/
theorem kartg_beweismittel_klage :
    klageGenuegt (kt 2016 12 27) .ja .ja = some .ja ∧ klageGenuegt (kt 2026 3 2) .nein .ja = some .nein ∧ klageGenuegt (kt 2026 3 2) .ja .nein = some .nein ∧ klageGenuegt (kt 2026 3 2) .ja .offen = some .offen ∧ klageGenuegt (kt 2016 12 26) .ja .ja = none := by
  decide

/-! ## Unterlagen aus dem Akt der Wettbewerbsbehörde (§ 37k Abs 2 bis 5 und 8) -/

/-- Was offengelegt werden soll. -/
inductive Unterlage where
  /-- Das Beweismittel ist in keinem Akt einer Wettbewerbsbehörde. -/
  | nichtImAkt
  /-- Es liegt im Akt, besteht aber unabhängig vom Verfahren, zum Beispiel eine E-Mail, die bei einer Hausdurchsuchung mitgenommen wurde. `vonDerBehoerde`: Es soll von der Behörde selbst kommen und nicht von einer Partei oder einem Dritten. -/
  | unabhaengig (vonDerBehoerde : Bool)
  /-- Eigens für das Verfahren der Behörde erstellt, zum Beispiel die Antwort auf ein Auskunftsverlangen. -/
  | fuerVerfahrenErstellt
  /-- Von der Behörde im Verfahren erstellt und den Parteien übermittelt. -/
  | vonBehoerdeUebermittelt
  /-- Zurückgezogene Vergleichsausführung. -/
  | zurueckgezogenerVergleich
  /-- Kronzeugenerklärung. -/
  | kronzeugenerklaerung
  /-- Vergleichsausführung, die nicht zurückgezogen wurde. -/
  | vergleichsausfuehrung
  /-- Etwas anderes aus dem Akt, zum Beispiel ein interner Vermerk der Behörde. -/
  | sonstigesImAkt
  deriving DecidableEq, Repr

/-- § 37k Abs 3, 4 und 5 Satz 1: Darf das Gericht diese Unterlage überhaupt offenlegen lassen? Das gilt für die Behörde wie für Aufträge an die Parteien. `behoerdeFertig`: Die Wettbewerbsbehörde hat ihr Verfahren beendet.
    * @key p37k/abs3/satz1, p37k/abs3/z1, p37k/abs3/z2, p37k/abs3/z3, p37k/abs4/satz1, p37k/abs4/satz2, p37k/abs5/satz1 -/
def Unterlage.frei (u : Unterlage) (behoerdeFertig : Wertung) : Wertung :=
  match u with
  | .kronzeugenerklaerung | .vergleichsausfuehrung => .nein
  | .fuerVerfahrenErstellt | .vonBehoerdeUebermittelt | .zurueckgezogenerVergleich => behoerdeFertig
  | .nichtImAkt | .unabhaengig _ | .sonstigesImAkt => .ja

/-- § 37k Abs 2 Satz 2: Muss die Wettbewerbsbehörde vorher Stellung nehmen können?
    * @key p37k/abs2/satz2 -/
def Unterlage.behoerdeAnzuhoeren : Unterlage → Bool
  | .nichtImAkt | .unabhaengig false => false
  | _ => true

/-- § 37k Abs 7 Satz 3 und Abs 8: Welche Teile eines Dokuments kommen offen in den Prozess? Jeder Teil folgt seiner eigenen Regel.
    * @key p37k/abs7/satz3, p37k/abs8 -/
def offeneTeile (teile : List Unterlage) (behoerdeFertig : Wertung) : List Unterlage := teile.filter fun u => u.frei behoerdeFertig = .ja

/-- Kronzeugenerklärungen und Vergleichsausführungen bleiben immer gesperrt. Was für das Verfahren entstanden ist, wird mit seinem Ende frei. Eine E-Mail von damals ist auch vorher frei. Von einem Schreiben mit drei Teilen bleibt nur der gesperrte weg. -/
theorem kartg_beweismittel_listen :
    [Unterlage.kronzeugenerklaerung, .vergleichsausfuehrung].map (·.frei .ja) = [.nein, .nein] ∧ [Unterlage.fuerVerfahrenErstellt, .vonBehoerdeUebermittelt, .zurueckgezogenerVergleich].map (·.frei .ja) = [.ja, .ja, .ja] ∧
    [Unterlage.fuerVerfahrenErstellt, .vonBehoerdeUebermittelt, .zurueckgezogenerVergleich].map (·.frei .nein) = [.nein, .nein, .nein] ∧ [Unterlage.unabhaengig true, .unabhaengig false, .nichtImAkt, .sonstigesImAkt].map (·.frei .nein) = [.ja, .ja, .ja, .ja] ∧
    offeneTeile [.unabhaengig true, .kronzeugenerklaerung, .fuerVerfahrenErstellt] .ja = [.unabhaengig true, .fuerVerfahrenErstellt] ∧ offeneTeile [.unabhaengig true, .kronzeugenerklaerung, .fuerVerfahrenErstellt] .nein = [.unabhaengig true] := by
  decide

/-! ## Der Auftrag, Beweismittel offenzulegen (§ 37j Abs 2 bis 5) -/

/-- Ein Antrag auf Offenlegung gegen die andere Seite oder einen Dritten. -/
structure Antrag where
  /-- Es läuft ein Prozess um Ersatz nach einem Kartell oder Missbrauch. -/
  ersatzprozess : Bool
  /-- Eine Partei hat den Antrag gestellt und begründet. -/
  begruendet : Wertung
  /-- So genau abgegrenzt, wie es mit zumutbarem Aufwand möglich ist (Abs 3). -/
  abgegrenzt : Wertung
  /-- Wer offenlegen soll, wurde angehört. -/
  angehoert : Bool
  /-- Er kann über das Beweismittel verfügen. -/
  verfuegungsgewalt : Wertung
  /-- Die Abwägung nach Abs 4 ergibt, dass die Offenlegung verhältnismäßig ist. -/
  verhaeltnismaessig : Wertung
  unterlage : Unterlage
  /-- Die Wettbewerbsbehörde hat ihr Verfahren beendet. -/
  behoerdeFertig : Wertung
  /-- Die Wettbewerbsbehörde konnte Stellung nehmen. -/
  behoerdeGehoert : Bool
  deriving DecidableEq, Repr

/-- § 37j Abs 2 Satz 1 und Abs 3: Darf das Gericht die Offenlegung auftragen? `klage`: Tag des ersten Schriftsatzes; `none` vor dem 27. Dezember 2016.
    * @key p37j/abs2/satz1, p37j/abs3 -/
def Antrag.offenlegung (a : Antrag) (klage : KalenderTag) : Option Ausgang :=
  if klage.val.lt (kt 2016 12 27).val then none else
  let alles := und (ofBool (a.ersatzprozess && a.angehoert && (a.behoerdeGehoert || !a.unterlage.behoerdeAnzuhoeren))) (und (und a.begruendet a.abgegrenzt) (und (und a.verfuegungsgewalt a.verhaeltnismaessig) (a.unterlage.frei a.behoerdeFertig)))
  some (match alles with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen)

/-- Eine Klägerin will die Preislisten der Beklagten aus der Zeit des Kartells sehen. -/
def preislisten : Antrag := ⟨true, .ja, .ja, true, .ja, .ja, .nichtImAkt, .nein, false⟩

/-- Alle Bedingungen müssen erfüllt sein: ein laufender Prozess, ein begründeter und abgegrenzter Antrag, Anhörung, Verfügungsgewalt und Verhältnismäßigkeit. Eine Kronzeugenerklärung bekommt die Klägerin auch dann nicht. -/
theorem kartg_beweismittel_offenlegung :
    preislisten.offenlegung (kt 2016 12 27) = some .besteht ∧ preislisten.offenlegung (kt 2016 12 26) = none ∧ { preislisten with ersatzprozess := false }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧
    { preislisten with begruendet := .nein }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ { preislisten with abgegrenzt := .nein }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ { preislisten with angehoert := false }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧
    { preislisten with verfuegungsgewalt := .nein }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ { preislisten with verhaeltnismaessig := .nein }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ { preislisten with verhaeltnismaessig := .offen }.offenlegung (kt 2026 3 2) = some .offen ∧
    { preislisten with unterlage := .kronzeugenerklaerung, behoerdeFertig := .ja, behoerdeGehoert := true }.offenlegung (kt 2026 3 2) = some .ausgeschlossen := by
  decide

/-- Eine Antwort auf ein Auskunftsverlangen gibt es erst, wenn die Wettbewerbsbehörde fertig ist und sich äußern konnte. Eine alte E-Mail muss die Beklagte schon vorher und ohne Stellungnahme herausgeben; soll sie aus dem Akt der Behörde kommen, ist diese zu hören. -/
theorem kartg_beweismittel_behoerde :
    { preislisten with unterlage := .fuerVerfahrenErstellt, behoerdeFertig := .ja, behoerdeGehoert := true }.offenlegung (kt 2026 3 2) = some .besteht ∧ { preislisten with unterlage := .fuerVerfahrenErstellt, behoerdeFertig := .nein, behoerdeGehoert := true }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧
    { preislisten with unterlage := .fuerVerfahrenErstellt, behoerdeFertig := .ja }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ { preislisten with unterlage := .unabhaengig false }.offenlegung (kt 2026 3 2) = some .besteht ∧
    { preislisten with unterlage := .unabhaengig true }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ { preislisten with unterlage := .unabhaengig true, behoerdeGehoert := true }.offenlegung (kt 2026 3 2) = some .besteht ∧ { preislisten with unterlage := .sonstigesImAkt }.offenlegung (kt 2026 3 2) = some .ausgeschlossen := by
  decide

/-- Was bei der Abwägung vorgebracht wird. -/
inductive Gesichtspunkt where
  /-- Wie gut der Antrag durch bekannte Tatsachen gestützt ist (Abs 4 Z 1). -/
  | gestuetzt
  /-- Umfang und Kosten; keine ungezielte Suche (Abs 4 Z 2). -/
  | umfangUndKosten
  /-- Vertrauliche Informationen und ihr Schutz (Abs 4 Z 3). -/
  | vertrauliches
  /-- Ein anderes berechtigtes Interesse einer Partei oder eines Dritten. -/
  | anderesBerechtigtes
  /-- Der Wunsch, nicht auf Schadenersatz geklagt zu werden (Abs 5). -/
  | klagenVermeiden
  deriving DecidableEq, Repr

/-- § 37j Abs 4 und 5: Muss das Gericht das bei der Abwägung berücksichtigen (`besteht`), oder darf es das nicht (`ausgeschlossen`)?
    * @key p37j/abs4/satz1, p37j/abs4/z1, p37j/abs4/z2, p37j/abs4/z3, p37j/abs5 -/
def Gesichtspunkt.zaehlt : Gesichtspunkt → Ausgang
  | .klagenVermeiden => .ausgeschlossen
  | _ => .besteht

/-- Kosten, Geheimnisse und andere berechtigte Interessen zählen. Dass jemand Schadenersatzklagen vermeiden will, zählt nicht. -/
theorem kartg_beweismittel_abwaegung :
    [Gesichtspunkt.gestuetzt, .umfangUndKosten, .vertrauliches, .anderesBerechtigtes].map (·.zaehlt) = [.besteht, .besteht, .besteht, .besteht] ∧ Gesichtspunkt.klagenVermeiden.zaehlt = .ausgeschlossen := by
  decide

/-! ## Schutz vertraulicher Informationen (§ 37j Abs 6 und 7) -/

/-- Wie das Gericht Vertrauliches schützt. -/
inductive Schutz where
  /-- Auszug ohne die vertraulichen Stellen. -/
  | bereinigterAuszug
  /-- Verhandlung ohne Öffentlichkeit. -/
  | ohneOeffentlichkeit
  /-- Nur bestimmte Personen dürfen die Beweismittel kennen. `auchParteien`: Auch eine Partei oder ihr Vertreter wird ausgeschlossen. `parteienrechteUngebuehrlich`: Das schränkt die Rechte der Parteien ungebührlich ein. -/
  | personenkreis (auchParteien : Bool) (parteienrechteUngebuehrlich : Wertung)
  /-- Zusammenfassung durch einen Sachverständigen. -/
  | zusammenfassung
  /-- Eine andere Maßnahme. `wirksam`: Sie schützt die Informationen wirksam. -/
  | andere (wirksam : Wertung)
  deriving DecidableEq, Repr

/-- § 37j Abs 6: Darf das Gericht diese Maßnahme anordnen?
    * @key p37j/abs6/satz1, p37j/abs6/z1, p37j/abs6/z2, p37j/abs6/z3, p37j/abs6/z4 -/
def Schutz.zulaessig : Schutz → Ausgang
  | .bereinigterAuszug | .ohneOeffentlichkeit | .zusammenfassung => .besteht
  | .personenkreis auchParteien ungebuehrlich => if auchParteien then .ausgeschlossen else match ungebuehrlich with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen
  | .andere wirksam => folgeWenn wirksam

/-- Das Gericht kann den Kreis der Eingeweihten klein halten, aber nicht die Parteien und ihre Vertreter ausschließen. Es kann einen Sachverständigen beauftragen, das Vertrauliche zusammenzufassen. -/
theorem kartg_beweismittel_schutz :
    [Schutz.bereinigterAuszug, .ohneOeffentlichkeit, .zusammenfassung].map (·.zulaessig) = [.besteht, .besteht, .besteht] ∧ (Schutz.personenkreis false .nein).zulaessig = .besteht ∧ (Schutz.personenkreis true .nein).zulaessig = .ausgeschlossen ∧
    (Schutz.personenkreis false .ja).zulaessig = .ausgeschlossen ∧ (Schutz.personenkreis false .offen).zulaessig = .offen ∧ (Schutz.andere .ja).zulaessig = .besteht ∧ (Schutz.andere .nein).zulaessig = .nichtGeregelt := by
  decide

/-- § 37j Abs 7 Satz 1: Kann der Verpflichtete verlangen, ein Beweismittel vorerst nur dem Gericht zu zeigen? `einzelnBezeichnet`: Er nennt genau, welches. `verschwiegenheit`: Das Gesetz verpflichtet ihn zur Verschwiegenheit. `aussageverweigerung`: Er dürfte nach § 157 Abs 1 Z 2 bis 5 StPO die Aussage verweigern.
    * @key p37j/abs7/satz1 -/
def nurDemGericht (einzelnBezeichnet : Bool) (verschwiegenheit aussageverweigerung : Wertung) : Ausgang :=
  folgeWenn (und (ofBool einzelnBezeichnet) (oder verschwiegenheit aussageverweigerung))

/-- Eine Anwältin kann verlangen, dass zuerst nur das Gericht einen bestimmten Brief ihres Mandanten sieht. Ein pauschaler Hinweis auf „alle Akten“ genügt nicht. -/
theorem kartg_beweismittel_nur_gericht :
    nurDemGericht true .ja .nein = .besteht ∧ nurDemGericht true .nein .ja = .besteht ∧ nurDemGericht false .ja .ja = .nichtGeregelt ∧ nurDemGericht true .nein .nein = .nichtGeregelt ∧ nurDemGericht true .offen .nein = .offen := by
  decide

/-! ## Anfechtung und Durchsetzung (§ 37j Abs 8 und 9) -/

/-- Wer sich gegen die Entscheidung über die Offenlegung wehren will. -/
inductive Seite where
  /-- Wer offenlegen soll. -/
  | verpflichteter
  /-- Wer die Offenlegung begehrt. -/
  | antragsteller
  deriving DecidableEq, Repr

/-- Wann ein Rechtsmittel möglich ist. -/
inductive Zeitpunkt where
  | sofort
  | mitEndentscheidung
  /-- § 37j Abs 8 gibt hier kein Rechtsmittel. -/
  | nichtVorgesehen
  deriving DecidableEq, Repr

/-- § 37j Abs 8: Wann kann man die Entscheidung anfechten? `angeordnet`: Das Gericht hat die Offenlegung aufgetragen; sonst hat es sie verweigert.
    * @key p37j/abs8/satz1, p37j/abs8/satz2 -/
def anfechtung (angeordnet : Bool) : Seite → Zeitpunkt
  | .verpflichteter => if angeordnet then .sofort else .nichtVorgesehen
  | .antragsteller => if angeordnet then .nichtVorgesehen else .mitEndentscheidung

/-- Wer offenlegen muss, kann sich sofort wehren. Wer die Unterlagen nicht bekommt, muss bis zum Urteil warten. -/
theorem kartg_beweismittel_anfechtung :
    anfechtung true .verpflichteter = .sofort ∧ anfechtung false .antragsteller = .mitEndentscheidung ∧ anfechtung true .antragsteller = .nichtVorgesehen ∧ anfechtung false .verpflichteter = .nichtVorgesehen := by
  decide

/-- § 37j Abs 9: Darf das Prozessgericht die Offenlegung mit diesem Mittel erzwingen? Erst nach Rechtskraft und mit den Mitteln des § 79 AußStrG.
    * @key p37j/abs9/satz1, p37j/abs9/satz2 -/
def durchsetzung (rechtskraeftig : Bool) (m : Zwangsmittel79) (a : Pflichtart79) (angemessen : Wertung) : Ausgang :=
  if rechtskraeftig then zwangsmittelZulaessig79 m a angemessen else .ausgeschlossen

/-- Solange der Beschluss nicht rechtskräftig ist, gibt es keinen Zwang. Danach sind Geldstrafen möglich, das Gericht kann die Unterlagen auch abnehmen lassen. -/
theorem kartg_beweismittel_durchsetzung :
    durchsetzung true .geldstrafe .unvertretbar .ja = .besteht ∧ durchsetzung true .abnahme .unvertretbar .ja = .besteht ∧ durchsetzung false .geldstrafe .unvertretbar .ja = .ausgeschlossen ∧ durchsetzung true .geldstrafe .unvertretbar .nein = .ausgeschlossen := by
  decide

/-! ## Akten beischaffen (§ 37k Abs 1) und Hilfe bei der Schadenshöhe (§ 37l) -/

/-- § 37k Abs 1: Darf das Prozessgericht ein anderes Gericht oder eine Behörde um Unterlagen aus ihrem Akt ersuchen? `andersBeschaffbar`: Die Parteien oder Dritte könnten sie mit zumutbarem Aufwand selbst beschaffen.
    * @key p37k/abs1 -/
def aktenErsuchen (andersBeschaffbar : Wertung) : Ausgang :=
  match andersBeschaffbar with
  | .ja => .ausgeschlossen
  | .nein => .besteht
  | .offen => .offen

/-- Wer dem Gericht helfen soll, die Höhe des Schadens zu bestimmen. -/
inductive Stelle where
  | kartellgericht
  | bundeskartellanwalt
  | bundeswettbewerbsbehoerde
  /-- Eine andere Stelle, zum Beispiel die Europäische Kommission. -/
  | andere
  deriving DecidableEq, Repr

/-- § 37l: Kann diese Stelle dem Gericht bei der Höhe des Schadens helfen? Nur, wenn das Gericht sie darum ersucht.
    * @key p37l/t1 -/
def Stelle.hilftBeiHoehe (s : Stelle) (ersuchtVomGericht : Bool) : Ausgang :=
  if ersuchtVomGericht && s != .andere then .besteht else .nichtGeregelt

/-- Das Prozessgericht holt Akten nur, wenn die Parteien nicht selbst an die Unterlagen kommen. Bei der Höhe des Schadens können ihm Kartellgericht, Bundeskartellanwalt und Bundeswettbewerbsbehörde helfen, wenn es darum ersucht. -/
theorem kartg_beweismittel_amtshilfe :
    aktenErsuchen .nein = .besteht ∧ aktenErsuchen .ja = .ausgeschlossen ∧ aktenErsuchen .offen = .offen ∧ [Stelle.kartellgericht, .bundeskartellanwalt, .bundeswettbewerbsbehoerde].map (·.hilftBeiHoehe true) = [.besteht, .besteht, .besteht] ∧
    Stelle.andere.hilftBeiHoehe true = .nichtGeregelt ∧ Stelle.bundeswettbewerbsbehoerde.hilftBeiHoehe false = .nichtGeregelt := by
  decide

/-! ## Verbotene Beweismittel (§ 37k Abs 5 bis 7, § 37a Abs 3) -/

/-- Wer ein Beweismittel benutzt. -/
inductive Benutzer where
  /-- Wer selbst in den Akt der Wettbewerbsbehörde Einsicht genommen hat, oder wer in dessen Rechte eingetreten ist. -/
  | eingesehenOderNachfolger
  | anderer
  deriving DecidableEq, Repr

/-- Vor Gericht, aber in welchem Verfahren? -/
inductive Verfahren where
  /-- Prozess um Ersatz nach einem Kartell oder Missbrauch. -/
  | ersatzprozess
  /-- Das Verfahren vor dem Kartellgericht oder Kartellobergericht, in dem sich der Benutzer selbst verteidigt. -/
  | eigenesKartellverfahren
  /-- Streit, wer welchen Teil einer gemeinsam auferlegten Geldbuße trägt. -/
  | aufteilungGeldbusse
  /-- Ein anderes gerichtliches Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 37k Abs 5 Satz 2 und Abs 6, § 37a Abs 3, § 39 Abs 2 Satz 3: Ist es verboten, dieses Beweismittel zu benutzen? `nurDurchAkteneinsicht`: Es wurde nur durch Einsicht in den Akt der Wettbewerbsbehörde bekannt. `tag`: Tag der Benutzung.
    * @key p37k/abs5/satz2, p37k/abs6, p37a/abs3, p39/abs2/satz3 -/
def benutzungVerboten (u : Unterlage) (behoerdeFertig : Wertung) (nurDurchAkteneinsicht : Bool) (b : Benutzer) (v : Verfahren) (tag : KalenderTag) : Wertung :=
  let gesperrt := nicht (u.frei behoerdeFertig)
  let erfasst := oder gesperrt (ofBool nurDurchAkteneinsicht)
  let ab2021 := (kt 2021 9 10).val.le tag.val
  match v, b with
  | .ersatzprozess, .anderer => erfasst
  | .ersatzprozess, .eingesehenOderNachfolger => gesperrt
  | .eigenesKartellverfahren, .eingesehenOderNachfolger => .nein
  | .aufteilungGeldbusse, .eingesehenOderNachfolger =>
    if ab2021 && (u = .kronzeugenerklaerung || u = .vergleichsausfuehrung) then .nein else und erfasst .offen
  | _, _ => if ab2021 then erfasst else und erfasst .offen

/-- Eine Kronzeugenerklärung ist in einem Ersatzprozess immer verboten, seit 10. September 2021 auch in anderen Gerichtsverfahren. Wer selbst Akteneinsicht hatte, darf zulässige Unterlagen in seinem Ersatzprozess benutzen, aber in keinem anderen Prozess und nicht für andere Kläger. -/
theorem kartg_beweismittel_verwendung :
    benutzungVerboten .kronzeugenerklaerung .ja false .eingesehenOderNachfolger .ersatzprozess (kt 2018 5 7) = .ja ∧ benutzungVerboten .kronzeugenerklaerung .ja false .anderer .anderes (kt 2021 9 10) = .ja ∧ benutzungVerboten .kronzeugenerklaerung .ja false .anderer .anderes (kt 2021 9 9) = .offen ∧
    benutzungVerboten .vonBehoerdeUebermittelt .ja true .eingesehenOderNachfolger .ersatzprozess (kt 2026 3 2) = .nein ∧ benutzungVerboten .vonBehoerdeUebermittelt .nein true .eingesehenOderNachfolger .ersatzprozess (kt 2026 3 2) = .ja ∧ benutzungVerboten .vonBehoerdeUebermittelt .ja true .anderer .ersatzprozess (kt 2026 3 2) = .ja ∧
    benutzungVerboten .vonBehoerdeUebermittelt .ja true .eingesehenOderNachfolger .anderes (kt 2021 9 10) = .ja ∧ benutzungVerboten .vonBehoerdeUebermittelt .ja true .eingesehenOderNachfolger .anderes (kt 2021 9 9) = .offen ∧ benutzungVerboten .vonBehoerdeUebermittelt .ja true .anderer .anderes (kt 2026 3 2) = .ja ∧ benutzungVerboten .vonBehoerdeUebermittelt .ja true .anderer .anderes (kt 2020 3 2) = .offen ∧
    benutzungVerboten (.unabhaengig false) .nein false .anderer .ersatzprozess (kt 2026 3 2) = .nein ∧ benutzungVerboten (.unabhaengig false) .nein false .anderer .anderes (kt 2020 3 2) = .nein ∧ benutzungVerboten (.unabhaengig false) .nein false .anderer .anderes (kt 2026 3 2) = .nein := by
  decide

/-- Im eigenen Kartellverfahren darf man sich mit allem verteidigen, was im Akt steht. Müssen sich mehrere eine Geldbuße teilen, darf jeder von ihnen seit 10. September 2021 auch dort eine Kronzeugenerklärung oder Vergleichsausführung aus dem Akt benutzen, ein Fremder nicht. Ob er auch andere Unterlagen aus dem Akt benutzen darf, ist offen. -/
theorem kartg_beweismittel_eigenes_verfahren :
    benutzungVerboten .kronzeugenerklaerung .nein true .eingesehenOderNachfolger .eigenesKartellverfahren (kt 2026 3 2) = .nein ∧ benutzungVerboten .kronzeugenerklaerung .ja true .eingesehenOderNachfolger .aufteilungGeldbusse (kt 2021 9 10) = .nein ∧ benutzungVerboten .vergleichsausfuehrung .ja true .eingesehenOderNachfolger .aufteilungGeldbusse (kt 2021 9 10) = .nein ∧ benutzungVerboten .vonBehoerdeUebermittelt .ja true .eingesehenOderNachfolger .aufteilungGeldbusse (kt 2026 3 2) = .offen ∧ benutzungVerboten (.unabhaengig false) .ja false .eingesehenOderNachfolger .aufteilungGeldbusse (kt 2026 3 2) = .nein ∧
    benutzungVerboten .kronzeugenerklaerung .ja true .eingesehenOderNachfolger .aufteilungGeldbusse (kt 2021 9 9) = .offen ∧ benutzungVerboten .kronzeugenerklaerung .ja true .anderer .aufteilungGeldbusse (kt 2026 3 2) = .ja ∧ benutzungVerboten .kronzeugenerklaerung .ja true .anderer .eigenesKartellverfahren (kt 2026 3 2) = .ja ∧
    benutzungVerboten (.unabhaengig false) .ja false .eingesehenOderNachfolger .aufteilungGeldbusse (kt 2021 9 9) = .nein ∧ benutzungVerboten .vonBehoerdeUebermittelt .ja true .eingesehenOderNachfolger .aufteilungGeldbusse (kt 2021 9 9) = .offen := by
  decide

/-- Wer bei der Prüfung nach § 37k Abs 7 eine Rolle spielen kann. -/
inductive Beteiligter where
  | zustaendigeBehoerde
  /-- Der Verfasser des Beweismittels, zum Beispiel der Kronzeuge. -/
  | verfasser
  /-- Wer offenlegen soll. -/
  | offenlegungspflichtiger
  /-- Andere Parteien oder Dritte, auch wer die Offenlegung begehrt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 37k Abs 7 Satz 1: Darf sich das Gericht das Dokument vorlegen lassen, um zu prüfen, ob es eine Kronzeugenerklärung oder Vergleichsausführung ist? `vorgebracht`: Jemand hat das vorgebracht.
    * @key p37k/abs7/satz1 -/
def vorlageZurPruefung (vorgebracht : Bool) : Ausgang := if vorgebracht then .besteht else .nichtGeregelt

/-- § 37k Abs 7 Satz 2: Darf das Gericht bei dieser Prüfung mit diesem Beteiligten sprechen?
    * @key p37k/abs7/satz2 -/
def Beteiligter.beiPruefung : Beteiligter → Ausgang
  | .zustaendigeBehoerde | .verfasser => .besteht
  | .offenlegungspflichtiger | .andere => .ausgeschlossen

/-- § 37k Abs 7 Satz 4: Kann dieser Beteiligte die Entscheidung anfechten?
    * @key p37k/abs7/satz4 -/
def Beteiligter.kannAnfechten : Beteiligter → Ausgang
  | .verfasser | .offenlegungspflichtiger => .besteht
  | .zustaendigeBehoerde | .andere => .ausgeschlossen

/-- § 37k Abs 7 Satz 5: Darf das Gericht anderen Parteien oder Dritten Zugang geben? `nichtVerboten`: Es hat entschieden, dass das Dokument keine Kronzeugenerklärung oder Vergleichsausführung ist.
    * @key p37k/abs7/satz5 -/
def zugangFuerAndere (nichtVerboten rechtskraeftig : Bool) : Ausgang := if nichtVerboten && rechtskraeftig then .besteht else .ausgeschlossen

/-- Ist strittig, ob etwas eine Kronzeugenerklärung ist, sieht es sich zuerst nur das Gericht an. Es darf dabei nur die Wettbewerbsbehörde und den Verfasser fragen. Der Kläger bekommt das Dokument erst nach einer rechtskräftigen Entscheidung, und anfechten kann er sie nicht. -/
theorem kartg_beweismittel_pruefung :
    vorlageZurPruefung true = .besteht ∧ vorlageZurPruefung false = .nichtGeregelt ∧ [Beteiligter.zustaendigeBehoerde, .verfasser, .offenlegungspflichtiger, .andere].map (·.beiPruefung) = [.besteht, .besteht, .ausgeschlossen, .ausgeschlossen] ∧
    [Beteiligter.zustaendigeBehoerde, .verfasser, .offenlegungspflichtiger, .andere].map (·.kannAnfechten) = [.ausgeschlossen, .besteht, .besteht, .ausgeschlossen] ∧ zugangFuerAndere true true = .besteht ∧ zugangFuerAndere true false = .ausgeschlossen ∧ zugangFuerAndere false true = .ausgeschlossen := by
  decide

/-! ## Ordnungsstrafen (§ 37m) -/

/-- Was jemand getan hat. -/
inductive Verhalten where
  /-- Er hat ein relevantes Beweismittel dem Beweisführer entzogen, beseitigt oder unbrauchbar gemacht. `relevant`: Es war für den Prozess von Bedeutung. -/
  | beweisBeseitigt (relevant : Wertung)
  /-- Er hat Auflagen zum Schutz vertraulicher Informationen nicht erfüllt. -/
  | schutzVerletzt
  /-- Er hat ein Beweismittel benutzt. `verboten`: Das Ergebnis von `benutzungVerboten`. -/
  | beweisBenutzt (verboten : Wertung)
  /-- Er hat trotz Auftrags nicht offengelegt, das Beweismittel aber behalten. -/
  | nichtOffengelegt
  deriving DecidableEq, Repr

/-- § 37m: Ist eine Ordnungsstrafe in dieser Höhe zu verhängen? Sie trifft Parteien, ihre Vertreter und Dritte gleich. `klage`: Tag des ersten Schriftsatzes; `none` vor dem 27. Dezember 2016. Für ein Verhalten vor dem 1. Mai 2017 ist sie ausgeschlossen (§ 86 Abs 9 Satz 4).
    * @key p37m/t1/satz1, p37m/z1, p37m/z2, p37m/z3 -/
def Verhalten.ordnungsstrafe (v : Verhalten) (klage tag : KalenderTag) (betragCent : Nat) : Option Ausgang :=
  if klage.val.lt (kt 2016 12 27).val then none
  else if tag.val.lt (kt 2017 5 1).val || decide (10000000 < betragCent) then some .ausgeschlossen
  else some (match v with
  | .beweisBeseitigt relevant => folgeWenn relevant
  | .schutzVerletzt => .besteht
  | .beweisBenutzt verboten => folgeWenn verboten
  | .nichtOffengelegt => .nichtGeregelt)

/-- Wer Beweise vernichtet, Schutzauflagen missachtet oder eine Kronzeugenerklärung benutzt, zahlt bis zu 100.000 Euro. Wer nur nicht vorlegt, bekommt keine Ordnungsstrafe; gegen ihn gibt es die Zwangsmittel nach § 37j Abs 9. -/
theorem kartg_beweismittel_ordnungsstrafe :
    (Verhalten.beweisBeseitigt .ja).ordnungsstrafe (kt 2016 12 27) (kt 2017 5 1) 10000000 = some .besteht ∧ Verhalten.schutzVerletzt.ordnungsstrafe (kt 2026 3 2) (kt 2026 5 4) 500000 = some .besteht ∧ (Verhalten.beweisBenutzt .ja).ordnungsstrafe (kt 2026 3 2) (kt 2026 5 4) 500000 = some .besteht ∧
    Verhalten.nichtOffengelegt.ordnungsstrafe (kt 2026 3 2) (kt 2026 5 4) 500000 = some .nichtGeregelt ∧ (Verhalten.beweisBeseitigt .nein).ordnungsstrafe (kt 2026 3 2) (kt 2026 5 4) 500000 = some .nichtGeregelt ∧ (Verhalten.beweisBenutzt .nein).ordnungsstrafe (kt 2026 3 2) (kt 2026 5 4) 500000 = some .nichtGeregelt ∧
    Verhalten.schutzVerletzt.ordnungsstrafe (kt 2026 3 2) (kt 2026 5 4) 10000001 = some .ausgeschlossen ∧ Verhalten.schutzVerletzt.ordnungsstrafe (kt 2017 1 9) (kt 2017 4 30) 500000 = some .ausgeschlossen ∧ Verhalten.schutzVerletzt.ordnungsstrafe (kt 2016 12 26) (kt 2026 5 4) 500000 = none := by
  decide

end AustrianLawLean.KartG.SchadenBeweismittel
