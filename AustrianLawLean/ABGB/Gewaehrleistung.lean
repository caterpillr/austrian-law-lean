import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.MangelSchadenersatz
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VGG.Frist
import AustrianLawLean.VGG.Geltungsbereich

/-!
# Gewährleistung nach dem ABGB (§§ 922, 924, 932 ABGB)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 922 (`NOR40018128`), § 924 (`NOR40018129`), § 932 (`NOR40237219`, für Verträge, die nach dem 31. Dezember 2021 geschlossen wurden, § 1503 Abs 20 ABGB), § 933 (`NOR40237220`).

Zitate:
* **§ 922 Abs 1 ABGB:** „Wer einem anderen eine Sache gegen Entgelt überlässt, leistet Gewähr, dass sie dem Vertrag entspricht. Er haftet also dafür, dass die Sache die bedungenen oder gewöhnlich vorausgesetzten Eigenschaften hat, dass sie seiner Beschreibung, einer Probe oder einem Muster entspricht und dass sie der Natur des Geschäftes oder der getroffenen Verabredung gemäß verwendet werden kann.“
* **§ 922 Abs 2 ABGB:** „Ob die Sache dem Vertrag entspricht, ist auch danach zu beurteilen, was der Übernehmer auf Grund der über sie gemachten öffentlichen Äußerungen des Übergebers oder des Herstellers, vor allem in der Werbung und in den der Sache beigefügten Angaben, erwarten kann; das gilt auch für öffentliche Äußerungen einer Person, die die Sache in den Europäischen Wirtschaftsraum eingeführt hat oder die sich durch die Anbringung ihres Namens, ihrer Marke oder eines anderen Kennzeichens an der Sache als Hersteller bezeichnet. Solche öffentlichen Äußerungen binden den Übergeber jedoch nicht, wenn er sie weder kannte noch kennen konnte, wenn sie beim Abschluss des Vertrags berichtigt waren oder wenn sie den Vertragsabschluss nicht beeinflusst haben konnten.“
* **§ 924 ABGB:** „Der Übergeber leistet Gewähr für Mängel, die bei der Übergabe vorhanden sind. Dies wird bis zum Beweis des Gegenteils vermutet, wenn der Mangel innerhalb von sechs Monaten nach der Übergabe hervorkommt. Die Vermutung tritt nicht ein, wenn sie mit der Art der Sache oder des Mangels unvereinbar ist.“
* **§ 932 Abs 2 ABGB:** „Zunächst kann der Übernehmer nur die Verbesserung oder den Austausch der Sache verlangen, es sei denn, dass die Verbesserung oder der Austausch unmöglich ist oder für den Übergeber, verglichen mit der anderen Abhilfe, mit einem unverhältnismäßig hohen Aufwand verbunden wäre.“
* **§ 932 Abs 4 ABGB:** „Sind sowohl die Verbesserung als auch der Austausch unmöglich oder für den Übergeber mit einem unverhältnismäßig hohen Aufwand verbunden, so hat der Übernehmer das Recht auf Preisminderung oder, sofern es sich nicht um einen geringfügigen Mangel handelt, das Recht auf Auflösung des Vertrags. Dasselbe gilt, wenn der Übergeber die Verbesserung oder den Austausch verweigert oder nicht in angemessener Frist vornimmt, wenn diese Abhilfen für den Übernehmer mit erheblichen Unannehmlichkeiten verbunden wären oder wenn sie ihm aus triftigen, in der Person des Übergebers liegenden Gründen unzumutbar sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zum VGG

Für Kaufverträge über bewegliche körperliche Waren und für digitale Leistungen zwischen Unternehmer und Verbraucher, die ab 1. Jänner 2022 geschlossen wurden, gilt das VGG (`VGG.Geltungsbereich.anwendung`, dort § 1 VGG). Außerhalb davon (etwa Kauf von privat, zwischen Unternehmern, unbewegliche Sachen, lebende Tiere) gilt das ABGB (`regelwerk`). Die Vermutungsfrist des § 11 VGG ist länger als die des § 924 (`VGG.Frist.beweislage`, `VGG.Frist.vermutung_vgg_laenger_als_abgb`); die Behelfe beim Warenkauf stehen in `VGG.Behelfe`. Dieses Modul rechnet nur die Regeln des ABGB.

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur` für „ABGB § 922“ (152 Treffer, die ersten 20 gelistet), „ABGB § 924“ (9 Treffer, alle gelistet) und „ABGB § 932“ (327 Treffer, die ersten 20 gelistet). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 922 Abs 1, OGH RS0018547:** »Eine Leistung ist nur dann mangelhaft im Sinne des § 922 ABGB, wenn sie qualitativ oder quantitativ hinter dem Geschuldeten, das heißt dem Vertragsinhalt, zurückbleibt.« **RS0114333** (gewöhnlich vorausgesetzte Eigenschaften nach der Verkehrsauffassung).
* **§ 922 Abs 2, OGH RS0127170** (öffentliche Äußerungen des Übergebers, Herstellers, EWR-Importeurs oder Quasi-Herstellers).
* **§ 924, OGH RS0124354:** »§ 924 Satz 2 ABGB berührt in keiner Weise die Beweislast für das Vorliegen eines Mangels an sich.« Das Modell setzt deshalb einen hervorgekommenen Mangel voraus und vermutet nur, dass er bei der Übergabe vorhanden war.
* **§ 924, OGH RS0126586:** »Die Frist des § 924 zweiter Satz ABGB beginnt zu laufen, wenn der Käufer oder Werkbesteller in Annahmeverzug gerät; auf die (spätere) tatsächliche Übergabe kommt es in diesem Fall nicht an.«
* **§ 924, OGH RS0122926** (bleiben Zeitpunkt und Ursache unklar, geht das zu Lasten des Übergebers, wenn ihm der Entlastungsbeweis nicht gelingt), **RS0120550** (bei gebrauchten Sachen ist die Vermutung nicht generell ausgeschlossen), **RS0126728** (tritt nach einem Verbesserungsversuch derselbe Mangel wieder auf, beweist der Übergeber den Erfolg; nicht modelliert).
* **§ 932 Abs 2, OGH RS0128891** (das Wahlrecht zwischen Verbesserung und Austausch kommt dem Übernehmer zu, die Unverhältnismäßigkeit hat der Übergeber einzuwenden; ergangen zur alten Fassung), **RS0022044** (bei der Unverhältnismäßigkeit zählt auch die Wichtigkeit der Behebung).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung, die sich aus den gelesenen Rechtssätzen belegen ließe.

## Befunde

* **§ 922 Abs 1: Die Sache entspricht dem Vertrag nur, wenn die bedungenen und gewöhnlich vorausgesetzten Eigenschaften, die Beschreibung, Probe oder das Muster und die vereinbarte Verwendbarkeit stimmen (`mangelhaft_sobald_eine_fehlt`, `vertragsgemaess_wenn_alles_stimmt`).**
* **§ 922 Abs 2: Werbeaussagen binden den Übergeber nicht, wenn er sie weder kannte noch kennen konnte, wenn sie berichtigt waren oder den Abschluss nicht beeinflussen konnten (`aeusserung_bindet_ohne_ausnahme`, `jede_ausnahme_entbindet`, `kennen_koennen_genuegt`).**
* **§ 924: Kommt der Mangel innerhalb von sechs Monaten hervor, wird vermutet, dass er schon bei der Übergabe da war; die Vermutung entfällt, wenn sie mit der Art der Sache oder des Mangels unvereinbar ist, und kann widerlegt werden. Die sechs Monate beginnen mit der Übergabe, bei Annahmeverzug schon mit diesem (`vermutung_am_letzten_tag`, `vermutung_nach_frist_nicht`, `unvereinbar_keine_vermutung`, `gegenbeweis_widerlegt_924`, `vermutung_freier_tag_lesart`).**
* **§ 932: Zuerst nur Verbesserung oder Austausch; Preisminderung oder Auflösung erst bei Ausfall beider oder einem Grund des Abs 4 Satz 2; bei geringfügigem Mangel keine Auflösung (`zunaechst_keine_preisminderung`, `eine_abhilfe_unmoeglich`, `geringfuegig_nur_preisminderung`, `verweigerung_eroeffnet_behelfe`, `sekundaer_wie_geldersatz`).**

**Annahmen:** (1) Ob eine Eigenschaft fehlt, ob eine Abhilfe unmöglich oder unverhältnismäßig ist, ob der Übergeber sie verweigert oder verzögert und ob der Mangel geringfügig ist, sind Wertungen (`ja`, `nein`, `offen`). (2) Ob die Vermutung mit der Art der Sache oder des Mangels unvereinbar ist und ob der Gegenbeweis erbracht ist, sind Eingaben. (3) Die Unverhältnismäßigkeit ist als Einwand des Übergebers gedacht (RS0128891); sie wird nicht von Amts wegen geprüft. (4) Die Frist des § 924 Satz 2 endet am gleichnamigen Tag des sechsten Monats nach dem Beginn (wie `VGG.Frist.beweislage`). Sie ist eine Vermutungsfrist ohne Handlung und endet auch an einem freien Tag am rechnerischen Tag (Lesart); nach der Gegenlesart rückt sie nach § 903 Satz 3 ABGB (`vermutung_freier_tag_lesart`). Ein Mangel, der vor dem Beginn hervorkommt, wird nicht gerechnet.

## Nicht modelliert

* § 922: Die Verpflichtung gegen Entgelt, der Vertragsinhalt im Einzelfall, das Verhältnis zu den §§ 923, 928 bis 931 (`ABGB.GewaehrleistungFaelle`).
* § 924: Der Beweis, dass überhaupt ein Mangel vorliegt (RS0124354), und die Fälle wiederholter Verbesserung (RS0126728).
* § 925: Für Tiere bestimmt eine Verordnung (Viehmängelverordnung), inwieweit vermutet wird, dass ein Tier schon vor der Übergabe krank war; sie geht vor und ist nicht gerechnet, die Sechs-Monats-Rechnung gilt für Tiere nicht ohne Weiteres.
* § 932 Abs 3: Frist, Unannehmlichkeiten und Kostentragung der Verbesserung.
* Vieh (§ 933 Abs 2), Rechtsmängel (§ 933 Abs 1 Satz 2, Abs 3 Satz 2), Hemmung und Unterbrechung der Verjährung; Schadenersatz (`ABGB.MangelSchadenersatz`), Rückgriff (`VGG.Rueckgriff`), die frühere Fassung des § 932 für Verträge vor 2022.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 922, 924, 932, 933 ABGB (Gewährleistung), OGH RS0124354, RS0018547, RS0128891 | `mangelhaft_sobald_eine_fehlt`, `jede_ausnahme_entbindet`, `vermutung_am_letzten_tag`, `verjaehrung933_grenze`, `geringfuegig_nur_preisminderung`, `sekundaer_wie_geldersatz`

namespace AustrianLawLean.ABGB.Gewaehrleistung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.MangelSchadenersatz (Lage satz2 satz3 behelf933a2 keinGrund)

/-! ## Welche Regeln gelten -/

/-- Welches Regelwerk der Gewährleistung für den Vertrag gilt. -/
inductive Regelwerk where
  /-- Verbrauchergewährleistungsgesetz (Verbraucherkauf, digitale Leistung). -/
  | vgg
  /-- §§ 922 ff ABGB in der geltenden Fassung. -/
  | abgb
  /-- §§ 922 ff ABGB für Verträge vor 2022; § 932 alte Fassung ist nicht modelliert. -/
  | abgbVor2022
  deriving DecidableEq, Repr

/-- Abgrenzung: VGG und die neue Fassung des § 932 gelten für Verträge, die nach dem 31. Dezember 2021 geschlossen wurden
    (§ 1503 Abs 20 ABGB); ob das VGG den Vertrag erfasst, sagt `VGG.Geltungsbereich.anwendung`. -/
def regelwerk (v : VGG.Geltungsbereich.Vertrag) (vertragsschluss : Datum) : Regelwerk :=
  if vertragsschluss.jahr < 2022 then .abgbVor2022
  else
    match VGG.Geltungsbereich.anwendung v with
    | .warenkauf => .vgg
    | .digitaleLeistung => .vgg
    | .nurAktualisierungspflicht => .abgb
    | .nichtAnwendbar => .abgb

/-! ## Vertragsgemäßheit (§ 922 Abs 1) -/

/-- Fehlt der Sache etwas, das § 922 Abs 1 Satz 2 nennt? Jeweils eine Wertung, ob die Sache in diesem Punkt nicht entspricht. -/
structure Abweichung where
  /-- Eine bedungene oder gewöhnlich vorausgesetzte Eigenschaft fehlt. -/
  eigenschaftFehlt : Wertung
  /-- Sie entspricht der Beschreibung, der Probe oder dem Muster nicht. -/
  beschreibungVerfehlt : Wertung
  /-- Sie ist nach der Natur des Geschäfts oder der Verabredung nicht verwendbar. -/
  nichtVerwendbar : Wertung
  deriving DecidableEq, Repr

/-- § 922 Abs 1: Die Sache ist mangelhaft, wenn sie in einem der genannten Punkte nicht dem Vertrag entspricht.
    * @key 10001622/p922/abs1/satz1
    * @key 10001622/p922/abs1/satz2 -/
def mangelhaft (a : Abweichung) : Wertung :=
  a.eigenschaftFehlt.oder (a.beschreibungVerfehlt.oder a.nichtVerwendbar)

/-- **Befund:** Schon eine Abweichung in einem Punkt macht die Sache mangelhaft. -/
theorem mangelhaft_sobald_eine_fehlt (b c : Wertung) :
    mangelhaft ⟨.ja, b, c⟩ = .ja ∧ mangelhaft ⟨b, .ja, c⟩ = .ja ∧ mangelhaft ⟨b, c, .ja⟩ = .ja := by
  cases b <;> cases c <;> decide

/-- **Befund:** Stimmt alles, ist die Sache vertragsgemäß; bleibt ein Punkt offen, ist auch das Ergebnis offen. -/
theorem vertragsgemaess_wenn_alles_stimmt :
    mangelhaft ⟨.nein, .nein, .nein⟩ = .nein ∧ mangelhaft ⟨.offen, .nein, .nein⟩ = .offen := by decide

/-! ## Öffentliche Äußerungen (§ 922 Abs 2) -/

/-- Von wem die öffentliche Äußerung stammt. -/
inductive Aeusserer where
  | uebergeber
  | hersteller
  /-- Wer die Sache in den Europäischen Wirtschaftsraum eingeführt hat. -/
  | ewrImporteur
  /-- Wer sich durch Name, Marke oder Kennzeichen auf der Sache als Hersteller bezeichnet. -/
  | scheinhersteller
  /-- Jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 922 Abs 2: Zählt die öffentliche Äußerung bei dem, was der Übernehmer erwarten kann? Für andere Personen sagt
    die Vorschrift nichts (`offen`).
    * @key 10001622/p922/abs2/satz1
    * @key 10001622/p922/abs2/satz2 -/
def aeusserungBindet (von : Aeusserer) (kannte konnteKennen berichtigt konnteNichtBeeinflussen : Wertung) : Wertung :=
  match von with
  | .sonstige => .offen
  | _ => ((kannte.nicht.und konnteKennen.nicht).oder (berichtigt.oder konnteNichtBeeinflussen)).nicht

/-- **Befund:** Liegt keine der Ausnahmen vor, bindet die Äußerung des Herstellers. -/
theorem aeusserung_bindet_ohne_ausnahme : aeusserungBindet .hersteller .nein .ja .nein .nein = .ja := by decide

/-- **Befund (Ausnahmen):** Nichtkennen, Berichtigung und fehlender Einfluss entbinden jeweils. -/
theorem jede_ausnahme_entbindet :
    aeusserungBindet .uebergeber .nein .nein .nein .nein = .nein ∧
    aeusserungBindet .ewrImporteur .ja .ja .ja .nein = .nein ∧
    aeusserungBindet .scheinhersteller .ja .ja .nein .ja = .nein := by decide

/-- **Befund:** Wer die Äußerung nicht kannte, aber kennen konnte, ist gebunden; von anderen Personen ist nichts geregelt. -/
theorem kennen_koennen_genuegt :
    aeusserungBindet .hersteller .nein .ja .nein .nein = .ja ∧ aeusserungBindet .sonstige .ja .ja .nein .nein = .offen := by
  decide

/-! ## Vermutung der Mangelhaftigkeit bei Übergabe (§ 924) -/

/-- Lage zur Frage, ob der hervorgekommene Mangel schon bei der Übergabe vorhanden war. -/
inductive Uebergabelage where
  /-- Vermutet (Satz 2); der Übergeber kann das Gegenteil beweisen. -/
  | vermutet
  /-- Die Vermutung ist widerlegt. -/
  | widerlegt
  /-- Keine Vermutung: Der Übernehmer muss beweisen, dass der Mangel bei der Übergabe vorhanden war. -/
  | uebernehmerBeweist
  /-- Der Mangel kommt vor dem Beginn der Frist (Übergabe oder Annahmeverzug) hervor: nicht gerechnet. -/
  | vorFristbeginn
  deriving DecidableEq, Repr

/-- § 924: Die Vermutung nach den Sechs-Monats-Regeln des ABGB (wie `VGG.Frist.beweislage` ohne Verbrauchergeschäft);
    setzt einen hervorgekommenen Mangel voraus. `uebergabeOderAnnahmeverzug` ist der Tag der Übergabe, bei Annahmeverzug des
    Übernehmers der (frühere) Tag des Verzugs (RS0126586).
    * @key 10001622/p924/t1/satz1
    * @key 10001622/p924/t1/satz2
    * @key 10001622/p924/t1/satz3 -/
def uebergabelage (uebergabeOderAnnahmeverzug hervorgekommen : Datum) (unvereinbar gegenteilBewiesen : Bool) :
    Uebergabelage :=
  if Datum.lt hervorgekommen uebergabeOderAnnahmeverzug then .vorFristbeginn
  else if VGG.Frist.beweislage false uebergabeOderAnnahmeverzug hervorgekommen unvereinbar = .vermutungBeiUebergabe then
    (if gegenteilBewiesen then .widerlegt else .vermutet)
  else .uebernehmerBeweist

/-- **Befund (Grenzen):** Übergabe am 10. März 2026: Am 10. September 2026 gilt die Vermutung noch. -/
theorem vermutung_am_letzten_tag : uebergabelage ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ false false = .vermutet := by decide

/-- **Befund (Grenzen):** Am 11. September 2026 nicht mehr. -/
theorem vermutung_nach_frist_nicht : uebergabelage ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ false false = .uebernehmerBeweist := by decide

/-- **Befund (Satz 3):** Ist die Vermutung mit der Art der Sache oder des Mangels unvereinbar, tritt sie nicht ein. -/
theorem unvereinbar_keine_vermutung : uebergabelage ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ true false = .uebernehmerBeweist := by decide

/-- **Befund (Satz 2):** Der Gegenbeweis widerlegt die Vermutung. -/
theorem gegenbeweis_widerlegt_924 : uebergabelage ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ false true = .widerlegt := by decide

/-- **Befund:** Vor dem Beginn hervorgekommen, wird nicht gerechnet; am Beginn selbst gilt die Vermutung. -/
theorem vor_dem_beginn_nicht_gerechnet :
    uebergabelage ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ false false = .vorFristbeginn ∧
    uebergabelage ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ false false = .vermutet := by decide

/-- **Befund (Lesart, freier Tag):** Übergabe am 12. März 2026: Die sechs Monate enden am Samstag, 12. September. Kommt der
    Mangel am Montag, 14. September, hervor, gilt im Modell keine Vermutung mehr; nach der Gegenlesart (Ende rückt auf den
    Montag) wäre er noch in der Frist. -/
theorem vermutung_freier_tag_lesart :
    uebergabelage ⟨2026, 3, 12⟩ ⟨2026, 9, 14⟩ false false = .uebernehmerBeweist ∧
    (Grundlagen.Fristende.Regel.zivilrecht.ende Grundlagen.Fristende.argKalender
      (Datum.plusMonate ⟨2026, 3, 12⟩ 6).toTag).rechtzeitig (Datum.toTag ⟨2026, 9, 14⟩) = .ja := by decide +kernel

/-! ## Behelfe (§ 932) -/

/-- Ein Behelf des § 932 Abs 1. -/
inductive Behelf where
  | verbesserung
  | austausch
  | preisminderung
  | aufloesung
  deriving DecidableEq, Repr

/-- § 932 Abs 4: Dürfen Preisminderung oder Auflösung verlangt werden? Beide Abhilfen fallen aus (Satz 1) oder es liegt
    ein Grund des Satzes 2 vor. Die Umstände sind dieselben wie beim Geldersatz des § 933a Abs 2 (`Lage`).
    * @key 10001622/p932/abs4/satz2 -/
def sekundaer (x : Lage) : Wertung := (satz2 .jeweils x).oder (satz3 x)

/-- § 932 Abs 2 und 4: Steht der Behelf zu? Verbesserung und Austausch, solange die Abhilfe nicht unmöglich oder
    unverhältnismäßig aufwendig ist; Preisminderung, wenn `sekundaer`; Auflösung zusätzlich nur, wenn der Mangel nicht
    geringfügig ist. Die Verbesserung bleibt neben einem Grund des Satzes 2 nach dem Wortlaut wählbar.
    * @key 10001622/p932/abs1
    * @key 10001622/p932/abs2/satz1
    * @key 10001622/p932/abs4/satz1
    * @nicht-modelliert 10001622/p932/abs2/satz2: Kriterien der Unverhältnismäßigkeit, Wertung.
    * @nicht-modelliert 10001622/p932/abs3/satz1: Frist und Unannehmlichkeiten der Abhilfe.
    * @nicht-modelliert 10001622/p932/abs3/satz2: Kostentragung der Abhilfe. -/
def stehtZu (x : Lage) (geringfuegig : Wertung) : Behelf → Wertung
  | .verbesserung => (x.verbesserungUnmoeglich.oder x.verbesserungUnverhaeltnismaessig).nicht
  | .austausch => (x.austauschUnmoeglich.oder x.austauschUnverhaeltnismaessig).nicht
  | .preisminderung => sekundaer x
  | .aufloesung => (sekundaer x).und geringfuegig.nicht

/-- **Befund (Abs 2):** Ohne Grund des Abs 4 gibt es zunächst nur Verbesserung oder Austausch. -/
theorem zunaechst_keine_preisminderung :
    stehtZu keinGrund .nein .verbesserung = .ja ∧ stehtZu keinGrund .nein .austausch = .ja ∧
    stehtZu keinGrund .nein .preisminderung = .nein ∧ stehtZu keinGrund .nein .aufloesung = .nein := by decide

/-- **Befund (Abs 2 und 4):** Ist nur eine Abhilfe unmöglich, bleibt die andere; Preisminderung gibt es noch nicht. -/
theorem eine_abhilfe_unmoeglich :
    let x := { keinGrund with verbesserungUnmoeglich := .ja }
    stehtZu x .nein .verbesserung = .nein ∧ stehtZu x .nein .austausch = .ja ∧ stehtZu x .nein .preisminderung = .nein := by
  decide

/-- **Befund (Abs 4 Satz 1):** Bei geringfügigem Mangel gibt es Preisminderung, aber keine Auflösung. -/
theorem geringfuegig_nur_preisminderung :
    let x := { keinGrund with verbesserungUnmoeglich := .ja, austauschUnverhaeltnismaessig := .ja }
    stehtZu x .ja .preisminderung = .ja ∧ stehtZu x .ja .aufloesung = .nein ∧ stehtZu x .nein .aufloesung = .ja := by
  decide

/-- **Befund (Abs 4 Satz 2):** Verweigert der Übergeber, verzögert er, drohen erhebliche Unannehmlichkeiten oder sind die
    Abhilfen unzumutbar, stehen Preisminderung und Auflösung zu. -/
theorem verweigerung_eroeffnet_behelfe :
    stehtZu { keinGrund with verweigert := .ja } .nein .aufloesung = .ja ∧
    stehtZu { keinGrund with nichtInFrist := .ja } .nein .preisminderung = .ja ∧
    stehtZu { keinGrund with erheblicheUnannehmlichkeiten := .ja } .nein .preisminderung = .ja ∧
    stehtZu { keinGrund with unzumutbar := .ja } .nein .aufloesung = .ja := by decide

/-- **Befund (Verhältnis zu § 933a Abs 2):** Die Gründe für Preisminderung und Auflösung sind genau die für den
    Geldersatz wegen des Mangels selbst (RS0126731, Lesart `jeweils`). -/
theorem sekundaer_wie_geldersatz (x : Lage) :
    sekundaer x = .ja ↔ behelf933a2 .jeweils true x = .geldersatz := by
  unfold sekundaer behelf933a2
  cases h : (satz2 .jeweils x).oder (satz3 x) <;> simp

/-- **Befund (Abgrenzung):** Gebrauchtes Fahrrad von privat ist ABGB, der Verbraucherkauf beim Händler VGG, der Kauf vor
    2022 alte Rechtslage. -/
theorem regelwerk_beispiele :
    regelwerk { verbrauchergeschaeft := false, gegenstand := .ware } ⟨2026, 5, 1⟩ = .abgb ∧
    regelwerk { verbrauchergeschaeft := true, gegenstand := .ware } ⟨2026, 5, 1⟩ = .vgg ∧
    regelwerk { verbrauchergeschaeft := true, gegenstand := .lebendesTier } ⟨2022, 1, 1⟩ = .abgb ∧
    regelwerk { verbrauchergeschaeft := true, gegenstand := .ware } ⟨2021, 12, 31⟩ = .abgbVor2022 := by decide

/-- Digitale Leistung: beim Verbraucher VGG, zwischen Unternehmern ABGB (nur die Aktualisierungspflicht nach § 7 VGG
    bleibt); ein unmöglicher Austausch allein nimmt den Anspruch auf Austausch. -/
theorem regelwerk_und_austausch_beispiele :
    regelwerk { verbrauchergeschaeft := true, gegenstand := .digitaleLeistung, gegenZahlung := true } ⟨2026, 5, 1⟩ = .vgg ∧
    regelwerk { verbrauchergeschaeft := false, gegenstand := .digitaleLeistung, gegenZahlung := true } ⟨2026, 5, 1⟩ = .abgb ∧
    stehtZu { keinGrund with austauschUnmoeglich := .ja } .nein .austausch = .nein := by decide

/-! ## Gewährleistungsfrist und Verjährung beim Kauf (§ 933)

§ 933 (`NOR40237220`, Verträge ab 1. Jänner 2022, § 1503 Abs 20 ABGB): „Der Übergeber leistet Gewähr für jeden Mangel, der bei Übergabe der Sache vorliegt und innerhalb von zwei Jahren, bei einer unbeweglichen Sache innerhalb von drei Jahren nach diesem Zeitpunkt hervorkommt.“ (Abs 1) Die Rechte „verjähren drei Monate nach Ablauf der Gewährleistungsfrist“ (Abs 3), und „Die Parteien können eine Verkürzung oder Verlängerung der in Abs. 1 bis 3 vorgesehenen Fristen vereinbaren.“ (Abs 4). Ob eine vereinbarte Verkürzung im Einzelfall wirksam ist (§ 879 ABGB, gegenüber Verbrauchern § 9 KSchG), ist nicht gerechnet. -/

/-- § 933 Abs 1 und 4: Gewährleistungsfrist in Monaten. `vereinbarteMonate` ist eine wirksam vereinbarte andere Frist (Abs 4).
    * @key 10001622/p933/abs1/satz1
    * @key 10001622/p933/abs4
    * @nicht-modelliert 10001622/p933/abs1/satz2: Rechtsmängel, die bei der Übergabe vorliegen; keine Frist zum Hervorkommen.
    * @nicht-modelliert 10001622/p933/abs2/satz1: Frist bei Viehmängeln, Sonderfall mit Verordnung.
    * @nicht-modelliert 10001622/p933/abs2/satz2: Beginn nach Ablauf der Vermutungsfrist bei Vieh. -/
def fristMonate933 (unbeweglich : Bool) (vereinbarteMonate : Option Nat) : Nat :=
  vereinbarteMonate.getD (if unbeweglich then 36 else 24)

/-- § 933 Abs 3 Satz 1: Ende der Verjährung, drei Monate nach der Frist; wie § 28 Abs 1 VGG (`VGG.Frist.verjaehrungEnde`).
    * @key 10001622/p933/abs3/satz1
    * @nicht-modelliert 10001622/p933/abs3/satz2: Verjährung bei Rechtsmängeln ab Kenntnis. -/
def verjaehrungEnde933 (uebergabe : Datum) (unbeweglich : Bool) (vereinbarteMonate : Option Nat) : Grundlagen.Fristende.Ende :=
  VGG.Frist.verjaehrungEnde uebergabe (fristMonate933 unbeweglich vereinbarteMonate)

/-- § 933 Abs 3 Satz 3: Die Anzeige innerhalb der Verjährungsfrist erhält die Einrede gegen die Entgeltforderung.
    * @key 10001622/p933/abs3/satz3 -/
def einrede933 (anzeige uebergabe : Datum) (unbeweglich : Bool) (vereinbarteMonate : Option Nat) : Grundlagen.Wertung.Wertung :=
  VGG.Frist.einredeMoeglich anzeige uebergabe (fristMonate933 unbeweglich vereinbarteMonate)

/-- **Befund (Abs 1, 4):** Zwei Jahre beweglich, drei unbeweglich; eine Vereinbarung geht vor. -/
theorem frist933_werte :
    fristMonate933 false none = 24 ∧ fristMonate933 true none = 36 ∧ fristMonate933 false (some 12) = 12 ∧ fristMonate933 true (some 6) = 6 := by
  decide

/-- **Befund (Abs 3, Grenztage):** Übergabe am 10. März 2025: Die Verjährung endet am Montag, 10. Juni 2027; an diesem Tag ist die Klage noch rechtzeitig, am 11. Juni nicht. -/
theorem verjaehrung933_grenze :
    (verjaehrungEnde933 ⟨2025, 3, 10⟩ false none).rechtzeitig (Datum.toTag ⟨2027, 6, 10⟩) = .ja ∧
    (verjaehrungEnde933 ⟨2025, 3, 10⟩ false none).rechtzeitig (Datum.toTag ⟨2027, 6, 11⟩) = .nein := by
  decide +kernel

/-- **Befund (Abs 3 Satz 3):** Anzeige am letzten Tag erhält die Einrede, am Tag danach nicht. -/
theorem einrede933_grenze :
    einrede933 ⟨2027, 6, 10⟩ ⟨2025, 3, 10⟩ false none = .ja ∧ einrede933 ⟨2027, 6, 11⟩ ⟨2025, 3, 10⟩ false none = .nein := by
  decide +kernel

/-- **Befund (Abs 1):** Die Frist beweglicher Sachen läuft wie beim Verbraucherkauf; ohne Vereinbarung sind es dort und hier zwei Jahre. -/
theorem frist933_wie_vgg : fristMonate933 false none = VGG.Frist.fristMonate .ab1Oktober2026 false 0 := by decide

end AustrianLawLean.ABGB.Gewaehrleistung
