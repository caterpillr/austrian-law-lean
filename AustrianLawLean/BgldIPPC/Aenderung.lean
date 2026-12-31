import AustrianLawLean.Grundlagen.Fristende

/-!
# Bgld. IPPC-Anlagengesetz: Änderungen anzeigen, Kenntnisnahme, Anpassung an BVT (§§ 4, 7, 8 und 9)

Burgenländisches IPPC-Anlagen-, SEVESO III-Betriebe- und Umweltinformationsgesetz (Bgld. IAG), Gesetzesnummer 20000607,
RIS, Landesrecht Burgenland, Fassung vom 29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Fassung: § 4 (`LBG40016346`), seit 30. Oktober 2014; § 7 (`LBG40023565`), § 8 (`LBG40023566`) und § 9 (`LBG40023567`), seit 27. April 2021.

Zitate:
* § 4 Abs 3: „sind der Behörde spätestens vier Wochen vor ihrer Ausführung anzuzeigen.“
* § 7 Abs 4: „Das angezeigte Vorhaben gilt jedenfalls als genehmigt, wenn nicht binnen sechs Wochen der Bescheid zur Kenntnisnahme
  oder zur Untersagung erlassen wird.“
* § 8 Abs 4: „für einen Gesamtzeitraum von höchstens 9 Monaten vorübergehende Abweichungen“
* § 9 Abs 5: „Die Inhaberin oder der Inhaber hat innerhalb eines Jahres nach Veröffentlichung von BVT-Schlussfolgerungen zur
  Haupttätigkeit einer Anlage der Behörde mitzuteilen“
* § 9 Abs 7a: „innerhalb von vier Jahren nach der Veröffentlichung der BVT-Schlussfolgerungen zur Haupttätigkeit der Anlage“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die modellierten Fassungen gelten seit 27. April 2021 (§§ 7 bis 9) bzw. 30. Oktober 2014 (§ 4). Die Funktionen mit Stichtag antworten davor mit
`none`. Frühere Fassungen sind nicht gelesen.

## Lesarten

* Die Funktionen setzen voraus, dass die Anlage unter das Gesetz fällt (`BgldIPPC.Geltung.anlageErfasst`).
* Ist der 28. Tag vor der Ausführung frei, ist die Anzeige am nächsten Werktag `offen` (Lesart ohne Verschiebung: zu spät; mit § 33 Abs 2 AVG:
  rechtzeitig).
* Fristen nach vorne an freien Tagen: Ob § 33 Abs 2 AVG den Tag verschiebt, sagt das Gesetz nicht; das Modell antwortet dazwischen `offen`.
* Die COVID-19-Sondergesetze (22. März bis 30. April 2020) sind nicht berücksichtigt: Die Anzeige vor der Ausführung (§ 4 Abs 3, seit 2014) ist eine
  materiellrechtliche Pflicht, keine Frist in einem anhängigen Verfahren (Lesart, nicht geprüft).
* Die Sechswochenfrist des § 7 Abs 4 läuft ab Einlangen der vollständigen Anzeige (Satz 2 des Abs 4); für die Fiktion (Satz 3) wird derselbe
  Beginn angenommen.
* § 9 Abs 7a nennt nur den längeren Zeitraum, Abs 7b spricht allgemein davon, dass „ein anderer Zeitraum“ festgelegt wurde: Ein kürzerer festgelegter Zeitraum gilt. Ein längerer ohne die
  Voraussetzungen des § 8 Abs 2b verlängert nicht (Gegenlesart: Auch er bindet nach Abs 7b).
* Die Fiktion verlangt vollständige Unterlagen: nur `ja` löst sie aus.

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden.

## Befunde

* Schweigt die Behörde sechs Wochen nach Einlangen der vollständigen Anzeige, gilt das Vorhaben als genehmigt; die Fiktion gilt
  auch für ein Vorhaben, das eigentlich eine Bewilligung bräuchte (`fiktion_auch_bei_bewilligungspflicht`).
* Ohne Festlegung im Bescheid bleibt es bei vier Jahren (`anpassung_ohne_festlegung`); ein längerer Zeitraum setzt die Voraussetzungen des § 8
  Abs 2b voraus, ein kürzerer festgelegter gilt nach § 9 Abs 7b.

## Nicht modelliert

* Antragsunterlagen (§ 4 Abs 2), Parteistellung und Öffentlichkeit (§ 5), grenzüberschreitendes Verfahren (§ 6), Bescheidinhalt (§ 7 Abs 2; die Überwachungsabstände der Z 4, Abs 2a und 5 stehen in `Betreiberpflichten`).
* Wann eine Änderung wesentlich ist (§ 3 Abs 2 Z 5: erhebliche nachteilige Auswirkungen oder ein für sich erreichter
  Schwellenwert) und die Anzeige der Auflassung (§ 12 Abs 2): nicht gerechnet; die Einordnung ist Eingabe.
* Die Emissionsgrenzwerte des § 8 und die Sanierungsanordnungen (§ 9 Abs 7 bis 10).

@nicht-modelliert 20000607/p4@LBG40016346/abs1, 20000607/p4@LBG40016346/abs2: Bewilligungspflicht und Antragsunterlagen.
@nicht-modelliert 20000607/p7@LBG40023565/abs2/satz1, 20000607/p7@LBG40023565/abs5/satz2-4: Einleitung zum Bescheidinhalt und Überprüfungsbescheid der Behörde ohne Frist.
@nicht-modelliert 20000607/p7@LBG40023565/abs1, 20000607/p7@LBG40023565/abs1a, 20000607/p7@LBG40023565/abs1b, 20000607/p7@LBG40023565/abs2/z1-3, 20000607/p7@LBG40023565/abs2/z5-9, 20000607/p7@LBG40023565/abs3, 20000607/p7@LBG40023565/abs3a, 20000607/p7@LBG40023565/abs3b, 20000607/p7@LBG40023565/abs3c: Voraussetzungen und Inhalt der Bewilligung, Veröffentlichung: Wertungen und Verfahren.
@nicht-modelliert 20000607/p8@LBG40023566/abs1, 20000607/p8@LBG40023566/abs2, 20000607/p8@LBG40023566/abs2a, 20000607/p8@LBG40023566/abs2b, 20000607/p8@LBG40023566/abs2c, 20000607/p8@LBG40023566/abs2d, 20000607/p8@LBG40023566/abs3: Emissionsgrenzwerte, technische Wertungen.
@nicht-modelliert 20000607/p9@LBG40023567/abs1, 20000607/p9@LBG40023567/abs1a, 20000607/p9@LBG40023567/abs2, 20000607/p9@LBG40023567/abs4, 20000607/p9@LBG40023567/abs6, 20000607/p9@LBG40023567/abs6a, 20000607/p9@LBG40023567/abs6b, 20000607/p9@LBG40023567/abs7, 20000607/p9@LBG40023567/abs8, 20000607/p9@LBG40023567/abs9, 20000607/p9@LBG40023567/abs10: Instandhaltung, Meldungen, Prüfung und Anordnungen durch die Behörde.
-/
-- Modultabelle: §§ 4, 7, 8, 9 Bgld. IPPC-Anlagengesetz (Änderungsanzeige, Genehmigungsfiktion nach sechs Wochen, ein und vier Jahre nach BVT-Schlussfolgerungen, neun Monate für Zukunftstechnik) | `BgldIPPC.Aenderung.fiktion_auch_bei_bewilligungspflicht`

namespace AustrianLawLean.BgldIPPC.Aenderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Fassung der §§ 7 bis 9 seit 27. April 2021. -/
def geltungsbeginn : Datum := ⟨2021, 4, 27⟩

/-- 28 Tage rückwärts vom Tag `ausfuehrung`. -/
def rueckwaertsVierWochen (ausfuehrung : Datum) : Datum := (List.range 28).foldl (fun d _ => Datum.vortag d) ausfuehrung

/-- Fassung des § 4 seit 30. Oktober 2014. -/
def anzeigeBeginn : Datum := ⟨2014, 10, 30⟩

/-- Ist die Anzeige einer nicht bewilligungspflichtigen Änderung am Tag `anzeige` rechtzeitig, wenn die Ausführung am Tag `ausfuehrung`
beginnt? Spätestens vier Wochen (28 Tage) davor. Ist dieser Tag frei, ist offen, ob eine Anzeige am nächsten Werktag noch genügt (das Gesetz ordnet
die Verschiebung weder an noch schließt es sie aus). Für Ausführungen vor dem 30. Oktober 2014 (Fassung des § 4) `none`.

    @key 20000607/p4@LBG40016346/abs3 -/
def anzeigeRechtzeitig (ausfuehrung anzeige : Datum) : Option Wertung :=
  if Datum.lt ausfuehrung anzeigeBeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (rueckwaertsVierWochen ausfuehrung) anzeige)

/-- Was aus einer vollständig eingelangten Änderungsanzeige geworden ist. -/
inductive Anzeigestand where
  /-- § 7 Abs 4 Satz 3: gilt als genehmigt. -/
  | genehmigtDurchFiktion
  /-- Die Behörde hat die Anzeige innerhalb der Frist mit Bescheid zur Kenntnis genommen. -/
  | zurKenntnisGenommen
  /-- Die Behörde hat das Vorhaben innerhalb der Frist untersagt. -/
  | untersagt
  /-- Die Frist läuft noch. -/
  | schwebend
  /-- Eine Eingabe oder die Rechtslage ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Was die Behörde getan hat. -/
inductive Bescheid where
  /-- Kein Bescheid. -/
  | keiner
  /-- Kenntnisnahme (Tag der Erlassung). -/
  | kenntnisnahme (tag : Datum)
  /-- Untersagung (Tag der Erlassung). -/
  | untersagung (tag : Datum)

/-- Tag, mit dem die Sechswochenfrist nach Einlangen rechnerisch endet (42 Tage). -/
def fristEnde (einlangen : Datum) : Datum := Datum.plusTage einlangen 42

/-- Stand der Anzeige am Tag `heute`. Ein Bescheid innerhalb der Frist schlägt die Fiktion; nach ihrem Ende greift die Fiktion nur bei
vollständigen Unterlagen. Ein Bescheid an einem freien Tag nach dem rechnerischen Ende bleibt `offen`. `none` auch bei unmöglicher Reihenfolge (Bescheid vor dem
Einlangen oder nach `heute`).

    @key 20000607/p7@LBG40023565/abs4 -/
def anzeigestand (einlangen heute : Datum) (vollstaendig : Wertung) (b : Bescheid) : Option Anzeigestand :=
  let bescheidTag : Option Datum := match b with
    | .keiner => none
    | .kenntnisnahme tag => some tag
    | .untersagung tag => some tag
  if Datum.lt einlangen geltungsbeginn || Datum.lt heute einlangen ||
      (bescheidTag.any fun t => Datum.lt t einlangen || Datum.lt heute t) then none
  else some <|
    let nachFrist : Anzeigestand :=
      match vollstaendig with
      | .ja => .genehmigtDurchFiktion
      | _ => .offen
    let inFrist (tag : Datum) (r : Anzeigestand) : Anzeigestand :=
      match rechtzeitigMitOderOhneVerschiebung (fristEnde einlangen) tag with
      | .ja => r
      | .nein => nachFrist
      | .offen => .offen
    match b with
    | .kenntnisnahme tag => inFrist tag .zurKenntnisGenommen
    | .untersagung tag => inFrist tag .untersagt
    | .keiner =>
      match rechtzeitigMitOderOhneVerschiebung (fristEnde einlangen) heute with
      | .ja => .schwebend
      | .nein => nachFrist
      | .offen => .offen

/-- Die Fiktion fragt nicht, ob das Vorhaben eigentlich eine Bewilligung bräuchte: Es gibt dafür keine Eingabe, und nach dem Ende der Frist ohne
Bescheid ist es genehmigt. -/
theorem fiktion_auch_bei_bewilligungspflicht (e h : Datum) (he : Datum.lt e geltungsbeginn = false) (hh : Datum.lt h e = false)
    (hn : rechtzeitigMitOderOhneVerschiebung (fristEnde e) h = .nein) :
    anzeigestand e h .ja .keiner = some .genehmigtDurchFiktion := by
  unfold anzeigestand
  simp [he, hh, hn]

/-- Frist zur Mitteilung nach § 9 Abs 5: innerhalb eines Jahres nach Veröffentlichung der BVT-Schlussfolgerungen. Für Veröffentlichungen
vor dem 27. April 2021 antwortet das Modell nicht (§ 30 Abs 6 lässt für vor der Novelle 2014 veröffentlichte den Lauf später beginnen).

    @key 20000607/p9@LBG40023567/abs5 -/
def mitteilungRechtzeitig (veroeffentlichung tag : Datum) : Option Wertung :=
  if Datum.lt veroeffentlichung geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre veroeffentlichung 1) tag)

/-- Sind die Anpassungsmaßnahmen am Tag `tag` noch rechtzeitig (§ 9 Abs 7a und 7b)? Vier Jahre nach Veröffentlichung, oder innerhalb des von der
Behörde festgelegten anderen Zeitraums (Abs 7b). Einen längeren Zeitraum erlaubt Abs 7a nur, wenn die Voraussetzungen des § 8 Abs 2b vorliegen;
sind sie offen, ist zwischen den vier Jahren und dem festgelegten Tag `offen`. Ein freies Fristende ist offen.

    @key 20000607/p9@LBG40023567/abs7a, 20000607/p9@LBG40023567/abs7b -/
def anpassungRechtzeitig (veroeffentlichung : Datum) (festgelegt : Option Datum) (voraussetzungen8Abs2b : Wertung) (tag : Datum) :
    Option Wertung :=
  if Datum.lt veroeffentlichung geltungsbeginn then none
  else
    let regel := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre veroeffentlichung 4) tag
    some <| match festgelegt with
    | none => regel
    | some d =>
      let anders := rechtzeitigMitOderOhneVerschiebung d tag
      if Datum.le d (Datum.plusJahre veroeffentlichung 4) then anders
      else match voraussetzungen8Abs2b with
        | .ja => anders
        | .nein => regel
        | .offen => regel.oder (anders.und .offen)

/-- Ohne Festlegung im Bescheid bleibt es bei vier Jahren, gleich ob die Voraussetzungen vorlägen. -/
theorem anpassung_ohne_festlegung (v tag : Datum) (w w' : Wertung) :
    anpassungRechtzeitig v none w tag = anpassungRechtzeitig v none w' tag := rfl

/-- Ist die vorübergehende Abweichung für die Erprobung einer Zukunftstechnik von `von` bis `bis` zulässig? Gesamtzeitraum höchstens 9 Monate (`fruehereAbweichung`: gab es schon eine, ist offen, was übrig ist)
(am Tag, der neun Monate nach `von` die gleiche Zahl trägt, ist offen, ob er noch zählt), auf Antrag, und nur wenn danach die Technik beendet wird oder mindestens die BVT-Emissionswerte erreicht werden. „Höchstens“ ist eine Grenze, kein
Anspruch: die Behörde „kann“ genehmigen.

    @key 20000607/p8@LBG40023566/abs4 -/
def zukunftstechnikMoeglich (von bis : Datum) (fruehereAbweichung : Wertung) (antrag : Wertung) (beendetOderBvtErreicht : Wertung) : Option Wertung :=
  if Datum.lt von geltungsbeginn || Datum.lt bis von then none
  else
    let grenze := Datum.plusMonate von 9
    let dauer : Wertung := if Datum.lt bis grenze then .ja else if Datum.le bis grenze then .offen else .nein
    some ((dauer.und (fruehereAbweichung.nicht.oder .offen)).und (antrag.und beendetOderBvtErreicht))

/-- Ein Zeitraum, der über den neunten Monat hinausreicht, ist nie möglich, gleich wie die übrigen Voraussetzungen ausgehen. -/
theorem zukunftstechnik_hoechstens_neun (von bis : Datum) (f a b : Wertung) (hr : Datum.lt bis von = false) (hv : Datum.lt von geltungsbeginn = false)
    (h1 : Datum.lt bis (Datum.plusMonate von 9) = false) (h2 : Datum.le bis (Datum.plusMonate von 9) = false) :
    zukunftstechnikMoeglich von bis f a b = some .nein := by
  unfold zukunftstechnikMoeglich
  cases f <;> cases a <;> cases b <;> simp [hv, hr, h1, h2, Wertung.und, Wertung.oder, Wertung.nicht]

/- Anzeige: Ausführung am 1. März 2027 (Montag), letzter Tag der 1. Februar 2027 (Montag). -/
example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = some .ja := by decide
example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = some .nein := by decide
/- Ausführung am 7. März 2027: 28 Tage davor ist Sonntag, der 7. Februar; beim Montag ist offen, ob er genügt. -/
example : anzeigeRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 2, 7⟩ = some .ja := by decide
example : anzeigeRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 2, 8⟩ = some .offen := by decide
example : anzeigeRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 2, 9⟩ = some .nein := by decide
/- § 7 Abs 4: Einlangen 1. Juni 2027 (Dienstag), 42 Tage später 13. Juli 2027. -/
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 7, 13⟩ .ja .keiner = some .schwebend := by decide
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 7, 14⟩ .ja .keiner = some .genehmigtDurchFiktion := by decide
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 7, 14⟩ .offen .keiner = some .offen := by decide
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ .ja (.kenntnisnahme ⟨2027, 7, 13⟩) = some .zurKenntnisGenommen := by decide
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ .ja (.untersagung ⟨2027, 7, 13⟩) = some .untersagt := by decide
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ .ja (.untersagung ⟨2027, 7, 20⟩) = some .genehmigtDurchFiktion := by decide
example : anzeigestand ⟨2021, 4, 26⟩ ⟨2021, 8, 1⟩ .ja .keiner = none := by decide
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ .ja (.untersagung ⟨2027, 5, 31⟩) = none := by decide
example : anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ .ja (.untersagung ⟨2027, 7, 2⟩) = none := by decide
/- § 9 Abs 5 und 7a. -/
example : mitteilungRechtzeitig ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ = some .ja := by decide
example : mitteilungRechtzeitig ⟨2025, 3, 3⟩ ⟨2026, 3, 4⟩ = some .nein := by decide
example : mitteilungRechtzeitig ⟨2020, 1, 1⟩ ⟨2020, 6, 1⟩ = none := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ none .offen ⟨2029, 3, 6⟩ = some .nein := by decide
/- Der 3. März 2029 ist ein Samstag: am Montag, 5. März, wäre er nach § 33 Abs 2 AVG noch offen. -/
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ none .offen ⟨2029, 3, 3⟩ = some .ja := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .ja ⟨2031, 3, 3⟩ = some .ja := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .nein ⟨2031, 3, 3⟩ = some .nein := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .offen ⟨2031, 3, 3⟩ = some .offen := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .offen ⟨2028, 3, 3⟩ = some .ja := by decide
/- Ein kürzerer festgelegter Zeitraum (1. März 2027) gilt nach § 9 Abs 7b. -/
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2027, 3, 1⟩) .nein ⟨2027, 3, 2⟩ = some .nein := by decide
example : anzeigeRechtzeitig ⟨2014, 10, 29⟩ ⟨2014, 9, 1⟩ = none := by decide
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 9, 30⟩ .nein .ja .ja = some .ja := by decide
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 10, 1⟩ .nein .ja .ja = some .offen := by decide
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 10, 2⟩ .nein .ja .ja = some .nein := by decide
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 9, 30⟩ .nein .ja .offen = some .offen := by decide
example : zukunftstechnikMoeglich ⟨2021, 4, 26⟩ ⟨2021, 9, 30⟩ .nein .ja .ja = none := by decide
/- Gab es schon eine Abweichung, zählt sie zum Gesamtzeitraum; ihre Dauer kennt das Modell nicht. Ein Ende vor dem Beginn ist keine Eingabe. -/
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 5, 1⟩ .ja .ja .ja = some .offen := by decide
example : zukunftstechnikMoeglich ⟨2026, 5, 1⟩ ⟨2026, 1, 1⟩ .nein .ja .ja = none := by decide

end AustrianLawLean.BgldIPPC.Aenderung
