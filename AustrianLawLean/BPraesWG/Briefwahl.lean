import AustrianLawLean.BPraesWG.Ergebnis
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundespräsidentenwahl: Briefwahl, Einlangen und Weiterleitung (§ 5a Abs 16 und 17, § 10 Abs 3 und 5 BPräsWG)

Fassung: RIS, § 5a (`NOR40250958`) und § 10 (`NOR40250961`) des Bundespräsidentenwahlgesetzes 1971
(Gesetzesnummer 10000494), in der Fassung BGBl. I Nr. 7/2023, abgerufen am 24. Dezember 2026. Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

§ 10 Abs 3 Satz 4: „Die Wahlkarte ist, sofern sie nicht nach Stimmabgabe bei der ausstellenden Behörde zur
Weiterleitung an die zuständige Wahlbehörde hinterlegt wird, entweder so rechtzeitig an die zuständige
Bezirkswahlbehörde zu übermitteln, dass die Wahlkarte dort spätestens am Wahltag, 17.00 Uhr einlangt, oder am
Wahltag in einem Wahllokal während der Öffnungszeiten oder bei einer Bezirkswahlbehörde bis 17.00 Uhr
abzugeben.“

§ 10 Abs 3 Sätze 6 und 7: „Wahlkarten, die bei einer Stimmabgabe im Ausland bei einer österreichischen
Vertretungsbehörde oder einer österreichischen Einheit bis zum sechsten Tag vor dem Wahltag, bei einer
Vertretungsbehörde außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz bis zum neunten Tag
vor dem Wahltag, einlangen, sind von der Vertretungsbehörde oder der österreichischen Einheit an die
zuständige Bezirkswahlbehörde weiterzuleiten. Die Weiterleitung einer nach dem sechsten Tag vor dem Wahltag,
in Vertretungsbehörden außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz nach dem neunten
Tag vor dem Wahltag, einlangenden Wahlkarte durch eine österreichische Vertretungsbehörde oder eine
österreichische Einheit an die zuständige Bezirkswahlbehörde ist zulässig, wenn gewährleistet erscheint, dass
die Wahlkarte dennoch rechtzeitig bei der zuständigen Bezirkswahlbehörde einlangen kann, oder der
Wahlberechtigte in Kenntnis gesetzt wird, dass ein Einlangen möglicherweise nicht mehr rechtzeitig
gewährleistet ist.“

§ 10 Abs 5: „Die Stimmabgabe im Weg der Briefwahl ist nichtig, wenn […] 5. die Wahlkarte, außer im Fall des
§ 5a Abs. 17 nicht spätestens am Wahltag, 17.00 Uhr, bei einer Bezirkswahlbehörde eingelangt oder bis zu diesem
Zeitpunkt in einem Wahllokal abgegeben worden ist, 6. die Wahlkarte für den zweiten Wahlgang vor dem neunten
Tag nach dem Wahltag des ersten Wahlgangs einlangt oder offenkundig vor diesem Tag zur Stimmabgabe verwendet
worden ist.“

§ 5a Abs 17 Satz 1: „Am zweiten Tag vor dem Wahltag, nach 17.00 Uhr, hat die Gemeindewahlbehörde anhand der
Datenverarbeitung ZeWaeR die Anzahl der bei ihr zur Stimmabgabe mittels Briefwahl verwendeten, sowie der bei
ihr hinterlegten oder allenfalls gemäß § 60 Abs. 4 NRWO weitergeleiteten Wahlkarten festzustellen und die
Wahlkarten anschließend, nach Vorsortierung im Sinn von § 10 Abs 5 Z 1 bis 6, gegebenenfalls entsprechend der
Sprengelzugehörigkeit aufzuteilen.“

Für den zweiten Wahlgang gilt § 10 nach § 20 Abs 2 BPräsWG sinngemäß; § 10 Abs 5 Z 6 spricht ihn selbst an.

Die Tage vor dem Wahltag (§ 10 Abs 3 Sätze 6 und 7, § 5a Abs 17) zählt das Modell rückwärts ohne Verschiebung:
§ 24 Abs 1 BPräsWG (`NOR40042613`) wendet § 123 NRWO an (`NOR40137000`), nach dessen Abs 1 der „Beginn und Lauf
einer in diesem Bundesgesetz vorgesehenen Frist“ durch „Sonntage oder gesetzliche Feiertage nicht behindert“
wird; dass das auch für die Frist einer anderen Norm in der sinngemäßen Anwendung gilt, ist Lesart.

## Geltungsbeginn

§ 28 Abs 16 BPräsWG (`NOR40256589`): § 5a Abs 16 bis 18 und § 10 Abs 3 und 5 bis 8 in der Fassung BGBl. I
Nr. 7/2023 „treten mit 1. Jänner 2024 in Kraft.“ Für einen Wahltag vor dem 1. Jänner 2024 geben beide
Funktionen `none` (für `zeitlichNichtig`: `vor_2024`).

## Rechtsprechung

Abgefragt (24. 12. 2026): `ris.py judikatur "BundespräsidentenwahlG 1971 §10" --gericht Vfgh` und `… §5a`: je
ein Rechtssatz, VfGH WI6/2016, ECLI:AT:VFGH:2016:WI6.2016 (1. 7. 2016). Er erging zur Rechtslage vor BGBl. I
Nr. 7/2023 und wird hier nicht für die geltenden Z 5 und Z 6 herangezogen. Zu § 10 Abs 3 und Abs 5 in der
geltenden Fassung fand die Abfrage keinen Rechtssatz.

## Befunde

* Eine Wahlkarte, die bei der Bezirkswahlbehörde einlangt, ist nach Z 5 und Z 6 im zweiten Wahlgang genau dann
  nicht nichtig (ohne offenkundig frühere Verwendung), wenn der Tag im Fenster der Briefwahl liegt und am
  Wahltag selbst die Uhrzeit 17.00 nicht überschritten ist (`bezirk_zweiter_nein_gdw`).
* Die zulässige Weiterleitung aus dem Ausland sagt nichts über die Gültigkeit: Auch eine pflichtgemäß
  weiterzuleitende Karte ist nichtig, wenn sie nach dem Wahltag um 17.00 Uhr einlangt (Beispiel unter
  `bezirk_verspaetet`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 10 Abs 3 Satz 6 sagt „außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz“. Wörtlich
  liegt jeder Ort außerhalb des einen oder des anderen, sofern er nicht in beiden zugleich liegt
  (`woertlich_immer_ausserhalb`); die Neun-Tage-Regel gälte dann auch in Deutschland. Das Modell liest
  ‚außerhalb beider‘ (Lesart). Dafür sprechen die Materialien zur gleich lautenden Änderung des § 60 Abs 2 NRWO
  im selben Gesetz (Wahlrechtsänderungsgesetz 2011; Ausschussbericht 1257 BlgNR XXIV. GP, zu Z 12 des
  Abänderungsantrags, gelesen am 24. Dezember 2026): Unterschieden werde, ‚ob eine Vertretungsbehörde einerseits
  innerhalb des Europäischen Wirtschaftsraumes (EWR) oder der Schweiz oder andererseits außerhalb dieses Bereichs
  liegt‘, mit dem 6. Tag innerhalb und dem 9. Tag außerhalb. Die Übertragung auf das BPräsWG ist eine
  **Analogie**.
* § 5a Abs 16 Satz 2 erlaubt die sofortige Stimmabgabe im zweiten Wahlgang „erst ab dem der Kundmachung […]
  folgenden Tag“; § 10 Abs 4 und Abs 5 Z 6 nennen den neunten Tag nach dem ersten Wahlgang. Das Modell liest
  beide als notwendige Bedingungen nebeneinander (bei rechtzeitiger Anordnung liegt jeder Tag ab dem neunten
  nach der Kundmachung: `Ergebnis.briefwahl_nach_anordnung`). Ob eine vor dem neunten Tag bei der Gemeinde
  hinterlegte Karte im Sinn der Z 6 ‚einlangt‘, lässt der Text offen (`.offen`; steht die offenkundig frühere
  Verwendung fest, ist sie nichtig).

## Nicht modelliert

* § 10 Abs 5 Z 1 bis 4 und 7 bis 12 (Erklärung, Verschluss, Beschädigung, Daten, Wahlkuverts): Das Ergebnis
  `.nein` heißt nur, dass Z 5 und Z 6 nicht erfüllt sind, nicht dass die Stimme gültig ist.
* Die Öffnungszeiten der Wahllokale selbst: Ob das Wahllokal offen war, ist eine Eingabe (`Eingang.wahllokal`).
  Ob eine außerhalb der Öffnungszeiten bis 17.00 Uhr angenommene Karte nach Z 5 nichtig ist, bleibt offen.
* Die Abgabe durch einen Überbringer (§ 10 Abs 3 Satz 5): Sie ist zulässig und ändert am Ergebnis nichts.
* Eine nach der Feststellung des § 5a Abs 17 bei der Gemeinde hinterlegte Karte: `.offen`, wenn bis zum
  Wahltag 17.00 Uhr hinterlegt (ihr weiterer Weg ist nicht geregelt).
* Die Zustellvereinbarung mit dem Universaldienstbetreiber (Abs 6), die Behandlung bei den Wahlbehörden
  (Abs 6 bis 8, § 14a).
-/

-- Modultabelle: §§ 5a, 10 und 28 BPräsWG (Briefwahl: Einlangen, Weiterleitung aus dem Ausland, Nichtigkeit) | `bezirk_verspaetet`, `bezirk_zweiter_nein_gdw`, `vor_dem_neunten_tag`, `hinterlegt_vor_dem_neunten_tag`, `in_kenntnis_genuegt`

namespace AustrianLawLean.BPraesWG.Briefwahl

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool oder)
open AustrianLawLean.BPraesWG.Ergebnis (zweiterWahlgang briefwahlZweiterWahlgangMoeglich)

/-- Inkrafttreten der Fassung BGBl. I Nr. 7/2023 (§ 28 Abs 16): 1. Jänner 2024. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-- 17.00 Uhr in Minuten seit Mitternacht. -/
def siebzehnUhr : Nat := 17 * 60

/-- Spätestens am Tag `bis` um 17.00 Uhr (17.00 eingeschlossen). -/
def bisSiebzehn (bis tag minute : Nat) : Bool := tag < bis || (tag == bis && minute ≤ siebzehnUhr)

/-- Wohin die verschlossene Wahlkarte gelangt ist (§ 10 Abs 3). Tage als Tageszahl, Uhrzeit in Minuten. -/
inductive Eingang where
  /-- Bei der Bezirkswahlbehörde eingelangt oder dort abgegeben; auch wenn sie die Karte danach an die
      Gemeindewahlbehörde übermittelt (§ 10 Abs 6, § 60 Abs 4 NRWO): Der Tag des Einlangens bleibt maßgeblich. -/
  | bezirk (tag minute : Nat)
  /-- Am Wahltag um `minute` in einem Wahllokal abgegeben. `geoeffnet`: ob das Wahllokal zu diesem Zeitpunkt
      offen war (§ 10 Abs 3 Satz 4 „während der Öffnungszeiten“); die Öffnungszeiten setzt das Gesetz nicht
      selbst fest, deshalb eine Eingabe. -/
  | wahllokal (minute : Nat) (geoeffnet : Wertung)
  /-- Bei der Gemeinde nach Stimmabgabe hinterlegt (§ 5a Abs 16), ohne zuvor bei der Bezirkswahlbehörde
      eingelangt zu sein. -/
  | gemeinde (tag minute : Nat)
  /-- Weder eingelangt noch abgegeben. -/
  | nie
  deriving DecidableEq, Repr

/-- Erster oder zweiter Wahlgang; beim zweiten mit dem Wahltag des ersten. -/
inductive Wahlgang where
  | erster
  | zweiter (ersterWahltag : Nat)
  deriving DecidableEq, Repr

/-- § 10 Abs 5 Z 5: nicht spätestens am Wahltag um 17.00 Uhr eingelangt oder im Wahllokal abgegeben, außer im
    Fall des § 5a Abs 17. Die Ausnahme erfasst, was bis zur Feststellung am zweiten Tag vor dem Wahltag um
    17.00 Uhr bei der Gemeinde ist (Lesart); eine spätere Hinterlegung bis zum Wahltag um 17.00 Uhr ist `.offen`.
    Im Wahllokal ist die Abgabe bis 17.00 Uhr nur dann sicher nicht nichtig, wenn das Wahllokal offen war; war es
    geschlossen oder ist das offen, ist das Ergebnis `.offen` (Z 5 nennt nur 17.00 Uhr, Abs 3 Satz 4 die
    Öffnungszeiten). Nach 17.00 Uhr ist sie nichtig. -/
def z5 (wahltag : Nat) : Eingang → Wertung
  | .bezirk tag minute => ofBool (!bisSiebzehn wahltag tag minute)
  | .wahllokal minute geoeffnet =>
      if minute ≤ siebzehnUhr then (if geoeffnet = .ja then .nein else .offen)
      else .ja
  | .gemeinde tag minute =>
      if bisSiebzehn (wahltag - 2) tag minute then .nein
      else if bisSiebzehn wahltag tag minute then .offen
      else .ja
  | .nie => .ja

/-- § 10 Abs 5 Z 6: im zweiten Wahlgang vor dem neunten Tag nach dem ersten Wahltag eingelangt oder offenkundig
    vor diesem Tag zur Stimmabgabe verwendet. `offenkundigVorher` ist die Wertung zur zweiten Alternative. Annahme: `erster` ist der Tag des
    ersten Wahlgangs zu demselben `wahltag` (der zweite liegt nach § 18 später; die Eingaben werden nicht verknüpft). Ob die
    Hinterlegung bei der Gemeinde ein Einlangen ist, ist offen. -/
def z6 (gang : Wahlgang) (eingang : Eingang) (offenkundigVorher : Wertung) : Wertung :=
  match gang with
  | .erster => .nein
  | .zweiter erster =>
      let eingelangtVorher : Wertung :=
        match eingang with
        | .bezirk tag _ => ofBool (decide (tag < erster + 9))
        | .gemeinde tag _ => if tag < erster + 9 then .offen else .nein
        | .wahllokal _ _ => .nein
        | .nie => .nein
      eingelangtVorher.oder offenkundigVorher

/-- Zeitliche Nichtigkeit nach § 10 Abs 5 Z 5 und Z 6. `none` für einen Wahltag vor dem 1. Jänner 2024. -/
def zeitlichNichtig (wahltag : Nat) (gang : Wahlgang) (eingang : Eingang) (offenkundigVorher : Wertung) :
    Option Wertung :=
  if wahltag < inkrafttreten then none
  else some ((z5 wahltag eingang).oder (z6 gang eingang offenkundigVorher))

/-- **Ausgewiesen.** § 28 Abs 16: Vor dem 1. Jänner 2024 sagt das Modell nichts. -/
theorem vor_2024 (w : Nat) (h : w < inkrafttreten) (g : Wahlgang) (e : Eingang) (o : Wertung) :
    zeitlichNichtig w g e o = none := by
  simp [zeitlichNichtig, h]

example : zeitlichNichtig (AVG.Fristen.tagNr 2022 10 9) .erster .nie .nein = none ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2023 12 31) .erster .nie .nein = none ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2024 1 1) .erster .nie .nein = some .ja := by decide

/-- Z 5: Nach dem Wahltag um 17.00 Uhr bei der Bezirkswahlbehörde eingelangt ist nichtig, in beiden Wahlgängen. -/
theorem bezirk_verspaetet (w tag minute : Nat) (g : Wahlgang) (o : Wertung) (hw : inkrafttreten ≤ w)
    (h : w < tag ∨ (tag = w ∧ siebzehnUhr < minute)) :
    zeitlichNichtig w g (.bezirk tag minute) o = some .ja := by
  have h5 : bisSiebzehn w tag minute = false := by
    simp [bisSiebzehn]; omega
  have hn : ¬ w < inkrafttreten := by omega
  simp [zeitlichNichtig, hn, z5, h5, ofBool, oder]

/-- Grenzfälle zur Wahl am Sonntag, 23. April 2028: 17.00 Uhr ist rechtzeitig, 17.01 Uhr nicht, ebenso der
    Montag danach (auch für eine pflichtgemäß aus dem Ausland weitergeleitete Karte). -/
example :
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.bezirk (AVG.Fristen.tagNr 2028 4 23) 1020) .nein
      = some .nein ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.bezirk (AVG.Fristen.tagNr 2028 4 23) 1021) .nein
      = some .ja ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.bezirk (AVG.Fristen.tagNr 2028 4 24) 480) .nein
      = some .ja := by decide

/-- Wahllokal: bis 17.00 Uhr am Wahltag und bei offenem Lokal nicht nichtig; bei geschlossenem oder ungeklärtem
    Lokal offen; nach 17.00 Uhr nichtig. -/
example :
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.wahllokal 1020 .ja) .nein = some .nein ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.wahllokal 990 .nein) .nein = some .offen ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.wahllokal 990 .offen) .nein = some .offen ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.wahllokal 1021 .ja) .nein = some .ja := by decide

/-- § 5a Abs 17: Die bis zum zweiten Tag vor dem Wahltag um 17.00 Uhr bei der Gemeinde hinterlegte Karte muss
    nicht bei der Bezirkswahlbehörde einlangen; eine Minute später ist das Ergebnis offen, nach dem Wahltag um
    17.00 Uhr nichtig. -/
example :
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.gemeinde (AVG.Fristen.tagNr 2028 4 21) 1020) .nein
      = some .nein ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.gemeinde (AVG.Fristen.tagNr 2028 4 21) 1021) .nein
      = some .offen ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.gemeinde (AVG.Fristen.tagNr 2028 4 23) 1021) .nein
      = some .ja := by decide

/-- Z 6: Was vor dem neunten Tag bei der Bezirkswahlbehörde einlangt, ist im zweiten Wahlgang nichtig, auch wenn
    die frühere Verwendung nicht offenkundig ist. -/
theorem vor_dem_neunten_tag (w erster tag minute : Nat) (o : Wertung) (hw : inkrafttreten ≤ w)
    (h : tag < erster + 9) :
    zeitlichNichtig w (.zweiter erster) (.bezirk tag minute) o = some .ja := by
  have hn : ¬ w < inkrafttreten := by omega
  simp only [zeitlichNichtig, hn, ite_false, z6, h, decide_true]
  cases z5 w (.bezirk tag minute) <;> rfl

example : zeitlichNichtig (AVG.Fristen.tagNr 2028 5 21) (.zweiter (AVG.Fristen.tagNr 2028 4 23))
    (.bezirk (AVG.Fristen.tagNr 2028 5 1) 600) .nein = some .ja :=
  vor_dem_neunten_tag _ _ _ _ _ (by decide) (by decide)

/-- Z 5, Z 6 und § 10 Abs 4 passen zusammen: Am Wahltag des zweiten Wahlgangs (§ 18) ist die bei der
    Bezirkswahlbehörde eingelangte, nicht offenkundig früh verwendete Karte genau dann nicht nichtig, wenn ihr
    Eingangstag im Fenster der Briefwahl liegt und am Wahltag 17.00 Uhr nicht überschritten ist. -/
theorem bezirk_zweiter_nein_gdw (t tag minute : Nat) (hw : inkrafttreten ≤ zweiterWahlgang t) :
    zeitlichNichtig (zweiterWahlgang t) (.zweiter t) (.bezirk tag minute) .nein = some .nein ↔
      briefwahlZweiterWahlgangMoeglich t tag = true ∧ (tag = zweiterWahlgang t → minute ≤ siebzehnUhr) := by
  have hn : ¬ zweiterWahlgang t < inkrafttreten := by omega
  have key : ∀ a b : Bool, (ofBool a).oder ((ofBool b).oder .nein) = .nein ↔ a = false ∧ b = false := by decide
  simp only [zeitlichNichtig, hn, ite_false, z5, z6, Option.some.injEq, key]
  simp only [bisSiebzehn, briefwahlZweiterWahlgangMoeglich, Bool.not_eq_false', Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq, decide_eq_false_iff_not, beq_iff_eq]
  omega

/-- Erster Wahlgang am 23. April 2028, zweiter am 21. Mai 2028: Der neunte Tag ist der 2. Mai. -/
example :
    zweiterWahlgang (AVG.Fristen.tagNr 2028 4 23) = AVG.Fristen.tagNr 2028 5 21 ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 5 21) (.zweiter (AVG.Fristen.tagNr 2028 4 23))
      (.bezirk (AVG.Fristen.tagNr 2028 5 2) 0) .nein = some .nein := by decide

/-- Ab dem neunten Tag hängt Z 6 nur noch an der offenkundig früheren Verwendung: Das Ergebnis für eine
    rechtzeitig bei der Bezirkswahlbehörde eingelangte Karte ist genau diese Wertung. -/
theorem bezirk_rechtzeitig_haengt_an_wertung (w erster tag minute : Nat) (o : Wertung)
    (hw : inkrafttreten ≤ w) (h : erster + 9 ≤ tag) (h5 : bisSiebzehn w tag minute = true) :
    zeitlichNichtig w (.zweiter erster) (.bezirk tag minute) o = some o := by
  have hn : ¬ w < inkrafttreten := by omega
  have h9 : ¬ tag < erster + 9 := by omega
  simp [zeitlichNichtig, hn, z5, z6, h5, h9, ofBool]
  cases o <;> rfl

example : zeitlichNichtig (AVG.Fristen.tagNr 2028 5 21) (.zweiter (AVG.Fristen.tagNr 2028 4 23))
    (.bezirk (AVG.Fristen.tagNr 2028 5 10) 600) .offen = some .offen :=
  bezirk_rechtzeitig_haengt_an_wertung _ _ _ _ _ (by decide) (by decide) (by decide)

/-- Bei der Gemeinde vor dem neunten Tag hinterlegt: nichtig, wenn die frühe Verwendung offenkundig ist, sonst
    offen (ob die Hinterlegung ein Einlangen ist, sagt Z 6 nicht). Die Hinterlegung liegt hier vor der
    Feststellung des § 5a Abs 17. -/
theorem hinterlegt_vor_dem_neunten_tag (w erster tag minute : Nat) (o : Wertung) (hw : inkrafttreten ≤ w)
    (h : tag < erster + 9) (h17 : bisSiebzehn (w - 2) tag minute = true) :
    zeitlichNichtig w (.zweiter erster) (.gemeinde tag minute) o
      = some (if o = .ja then .ja else .offen) := by
  have hn : ¬ w < inkrafttreten := by omega
  simp [zeitlichNichtig, hn, z5, z6, h17, h]
  cases o <;> rfl

example : zeitlichNichtig (AVG.Fristen.tagNr 2028 5 21) (.zweiter (AVG.Fristen.tagNr 2028 4 23))
    (.gemeinde (AVG.Fristen.tagNr 2028 4 28) 600) .nein = some .offen :=
  hinterlegt_vor_dem_neunten_tag _ _ _ _ _ (by decide) (by decide) (by decide)

/-- Bei der Gemeinde genau am neunten Tag (2. Mai 2028) hinterlegt: nach Z 6 nicht zu früh. -/
example : zeitlichNichtig (AVG.Fristen.tagNr 2028 5 21) (.zweiter (AVG.Fristen.tagNr 2028 4 23))
    (.gemeinde (AVG.Fristen.tagNr 2028 5 2) 600) .nein = some .nein := by decide

/-! ## Weiterleitung aus dem Ausland (§ 10 Abs 3 Sätze 6 und 7) -/

/-- Wo eine österreichische Vertretungsbehörde liegt. Die Schweiz gehört nicht zum Europäischen Wirtschaftsraum,
    beides zugleich gibt es also nicht. -/
inductive Ort where
  | ewr
  | schweiz
  | sonst
  deriving DecidableEq, Repr

/-- Die Stelle im Ausland, bei der die Wahlkarte einlangt. -/
inductive Auslandsstelle where
  /-- Österreichische Vertretungsbehörde an diesem Ort. -/
  | vertretung (ort : Ort)
  /-- Österreichische Einheit. -/
  | einheit
  deriving DecidableEq, Repr

/-- „außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz“, gelesen als außerhalb beider
    (Lesart). -/
def ausserhalb (ort : Ort) : Bool := ort == .sonst

/-- Wörtlich gelesen: außerhalb des einen oder außerhalb des anderen. -/
def ausserhalbWoertlich (ort : Ort) : Bool := ort != .ewr || ort != .schweiz

/-- Wörtlich läge jeder Ort ‚außerhalb‘. -/
theorem woertlich_immer_ausserhalb (ort : Ort) : ausserhalbWoertlich ort = true := by
  cases ort <;> decide

/-- Deutschland (im EWR, nicht in der Schweiz): wörtlich außerhalb, nach der Lesart nicht. -/
example : ausserhalbWoertlich .ewr = true ∧ ausserhalb .ewr = false := by decide

/-- § 10 Abs 3 Satz 6: die Zahl der Tage vor dem Wahltag, bis zu denen die Karte weiterzuleiten ist. Die
    Neun-Tage-Regel nennt nur Vertretungsbehörden. -/
def vorlauf : Auslandsstelle → Nat
  | .vertretung o => if ausserhalb o then 9 else 6
  | .einheit => 6

/-- Was die Stelle mit der Karte zu tun hat. `ohneGrundlage`: keine der beiden Bedingungen des Satzes 7 liegt
    vor. -/
inductive Weiterleitung where
  | pflicht
  | zulaessig
  | offen
  | ohneGrundlage
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Sätze 6 und 7. `gewaehrleistet`: es erscheint gewährleistet, dass die Karte noch rechtzeitig
    einlangen kann. `inKenntnisGesetzt`: der Wahlberechtigte wird auf die Gefahr hingewiesen. Annahme: Die Karte langt vor
    dem Wahltag bei der Stelle ein. `none` für einen
    Wahltag vor dem 1. Jänner 2024. -/
def weiterleitung (wahltag einlangTag : Nat) (stelle : Auslandsstelle) (gewaehrleistet : Wertung)
    (inKenntnisGesetzt : Bool) : Option Weiterleitung :=
  if wahltag < inkrafttreten then none
  else if einlangTag + vorlauf stelle ≤ wahltag then some .pflicht
  else some (match gewaehrleistet.oder (ofBool inKenntnisGesetzt) with
    | .ja => .zulaessig
    | .offen => .offen
    | .nein => .ohneGrundlage)

/-- **Ausgewiesen:** Die Weiterleitung ist genau dann Pflicht, wenn die Karte spätestens am sechsten, außerhalb (Lesart) am
    neunten Tag vor dem Wahltag einlangt. -/
theorem weiterleitung_pflicht_gdw (w tag : Nat) (s : Auslandsstelle) (g : Wertung) (k : Bool)
    (hw : inkrafttreten ≤ w) :
    weiterleitung w tag s g k = some .pflicht ↔ tag + vorlauf s ≤ w := by
  have hn : ¬ w < inkrafttreten := by omega
  unfold weiterleitung
  rw [ite_eq_right hn]
  split
  · simp [*]
  · cases g <;> cases k <;> simp [oder, ofBool, *]

/-- Satz 7: Wird der Wahlberechtigte in Kenntnis gesetzt, ist die verspätete Weiterleitung zulässig, auch wenn
    offen oder verneint ist, dass die Karte rechtzeitig einlangen kann. -/
theorem in_kenntnis_genuegt (w tag : Nat) (s : Auslandsstelle) (g : Wertung) (hw : inkrafttreten ≤ w)
    (h : w < tag + vorlauf s) :
    weiterleitung w tag s g true = some .zulaessig := by
  have hn : ¬ w < inkrafttreten := by omega
  have h' : ¬ tag + vorlauf s ≤ w := by omega
  cases g <;> simp [weiterleitung, hn, h', oder, ofBool]

/-- Wahl am 23. April 2028: In Berlin ist eine am 17. April (sechster Tag) eingelangte Karte weiterzuleiten, in
    Washington muss sie dafür bis 14. April (neunter Tag) einlangen. -/
example :
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 17) (.vertretung .ewr) .nein false
      = some .pflicht ∧
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 18) (.vertretung .ewr) .nein false
      = some .ohneGrundlage ∧
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 14) (.vertretung .sonst) .nein false
      = some .pflicht ∧
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 15) (.vertretung .sonst) .offen false
      = some .offen ∧
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 15) (.vertretung .sonst) .ja false
      = some .zulaessig ∧
    weiterleitung (AVG.Fristen.tagNr 2023 12 31) (AVG.Fristen.tagNr 2023 12 1) .einheit .ja true = none ∧
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 17) .einheit .nein false
      = some .pflicht ∧
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 18) .einheit .nein false
      = some .ohneGrundlage ∧
    weiterleitung (AVG.Fristen.tagNr 2022 10 9) (AVG.Fristen.tagNr 2022 9 1) .einheit .ja true = none := by decide

example : weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 20) (.vertretung .sonst)
    .nein true = some .zulaessig :=
  in_kenntnis_genuegt _ _ _ _ (by decide) (by decide)

end AustrianLawLean.BPraesWG.Briefwahl
