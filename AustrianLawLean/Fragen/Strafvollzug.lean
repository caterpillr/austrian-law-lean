import AustrianLawLean.StVG.BedingteEntlassung
import AustrianLawLean.StVG.Hausarrest
import AustrianLawLean.StVG.Ausgang
import AustrianLawLean.StVG.Arbeitsverguetung
import AustrianLawLean.BewHG.Anordnung
import AustrianLawLean.StVG.Aufschub
import AustrianLawLean.StVG.Anstalten
import AustrianLawLean.StVG.Arbeitspflicht
import AustrianLawLean.StVG.VerpflegungKleidungHaftraum
import AustrianLawLean.StVG.Verwahrnisse
import AustrianLawLean.StVG.Briefverkehr
import AustrianLawLean.StVG.SchwangerschaftUndKind
import AustrianLawLean.StVG.Unfallrente
import AustrianLawLean.StVG.Unterbringungsformen
import AustrianLawLean.StVG.Anhoerung
import AustrianLawLean.StVG.Entlassung
import AustrianLawLean.StVG.Beschwerde
import AustrianLawLean.StVG.BesuchsueberwachungTelefonie
import AustrianLawLean.StVG.Ordnungsstrafen
import AustrianLawLean.StVG.Sicherheitsmassnahmen
import AustrianLawLean.StVG.Nachbetreuung
import AustrianLawLean.StVG.UnerlaubterVerkehr
import AustrianLawLean.StVG.MassnahmenVerweisung
import AustrianLawLean.StGB.VorbeugendeMassnahmen

/-!
# Fragen: Strafvollzug und Bewährungshilfe

Beispielfragen an die Module von AP 154 und an die StVG-Pakete 2 bis 6 (Strafvollzugsgesetz, Bewährungshilfegesetz, §§ 46, 48, 50 und 52 StGB). Die Antworten gelten im Modell (siehe Dateikopf der Module). Wertungen des Gerichts
(Prognose, Missbrauchsgefahr, „geeignete“ Unterkunft) sind in den Fragen als gegeben angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Strafvollzug

/-! ## Bedingte Entlassung: Zeit -/

open AustrianLawLean.AVG.Fristen AustrianLawLean.StVG.Strafzeit AustrianLawLean.StVG.BedingteEntlassung in
/-- **Frage:** Ich habe am 4. Jänner 2027 eine Freiheitsstrafe von fünf Monaten angetreten. Die Hälfte ist am 21. März 2027 vorbei. Kann ich dann schon bedingt entlassen werden, wenn die
    Prognose günstig ist? **Antwort:** Nein, nach § 46 Abs 1 StGB müssen mindestens drei Monate verbüßt sein; die Hälfte allein genügt nicht. Im Modell ist die zeitliche Voraussetzung am 4. April 2027
    erfüllt (90 Tage, drei Monate ab dem 4. Jänner, Lesart der Monatsrechnung); davor ist die bedingte Entlassung zeitlich nicht möglich, danach bei günstiger Prognose zu bewilligen. -/
theorem frage_kurze_strafe_bedingte_entlassung :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 5 } }
    pruefe v (tagNr 2027 3 21) true = .zeitNichtErreicht ∧ pruefe v (tagNr 2027 4 4) true = .bedingtNachzusehen := by
  decide

/-! ## Hausarrest: Höchstdauer -/

open AustrianLawLean.StVG.Strafzeit AustrianLawLean.StVG.Hausarrest in
/-- **Frage:** Ich habe wegen Betrugs eine Freiheitsstrafe zu verbüßen, bei der ich auch bei einer erwarteten bedingten Entlassung noch 24 Monate und einen Tag zu verbüßen hätte; ich habe Wohnung, Arbeit, Einkommen und
    Versicherung, die Mitbewohner stimmen zu. Kann ich den Strafvollzug im elektronisch überwachten Hausarrest beantragen? **Antwort:** Nein, die zu verbüßende oder noch zu verbüßende Strafzeit darf 24 Monate
    nicht übersteigen (§ 156c Abs 1 Z 1 StVG); bei 24 Monaten wäre er zu bewilligen. Eine längere verhängte Strafe schadet nicht, wenn der Rest nach der voraussichtlichen bedingten Entlassung die Grenze nicht übersteigt
    (§ 156c Abs 1 Z 1 mit § 145 Abs 2 StVG sinngemäß); das rechnet das Modell nicht, es nimmt die voraussichtlich zu verbüßende Strafzeit als gegeben. Bei Verurteilungen nach den Listen der Z 1 (etwa §§ 75, 76 StGB)
    liegt die Grenze bei zwölf Monaten. -/
theorem frage_hausarrest_24_monate :
    pruefe { antragBeispiel with strafzeit := { monate := 24, tage := 1 } } = .nichtZuBewilligen .strafzeit ∧
    pruefe { antragBeispiel with strafzeit := { monate := 24 } } = .zuBewilligen := by
  decide

/-! ## Strafunterbrechung: Begräbnis -/

open AustrianLawLean.AVG.Fristen AustrianLawLean.StVG.Strafzeit AustrianLawLean.StVG.Ausgang in
/-- **Frage:** Mein Vater wird begraben; ich verbüße seit 4. Jänner 2027 eine Strafe von 18 Monaten (am 5. Oktober 2027 sind 274 Tage verbüßt, ich bin nicht besonders gefährlich, eine Unterkunft ist
    gesichert). Bekomme ich dafür eine Unterbrechung des Strafvollzugs für neun Tage? **Antwort:** Nein, eine Unterbrechung aus diesem Anlass darf höchstens acht Tage dauern (§ 99 Abs 1 StVG); sieben Tage
    wären zu gewähren. Die Zeit der Unterbrechung wird in die Strafzeit eingerechnet; nur wenn sie widerrufen wird oder ich die Strafe nicht rechtzeitig
    wieder antrete, zählt die außerhalb der Strafhaft verbrachte Zeit nicht (§ 99 Abs 4 StVG, `nachUnterbrechung`). -/
theorem frage_begraebnis_unterbrechung :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    unterbrechung v (tagNr 2027 10 5) .begraebnis false 9 true = .dauerZuLang ∧
    unterbrechung v (tagNr 2027 10 5) .begraebnis false 7 true = .zuGewaehren := by
  decide

/-! ## Arbeitsvergütung: was bleibt -/

open AustrianLawLean.StVG.Arbeitsverguetung in
/-- **Frage:** Ich arbeite in der Justizanstalt im Monat 160 Stunden (9 600 Minuten) in leichter Hilfsarbeit. Bleibt mir von der Arbeitsvergütung nur ein Viertel? **Antwort:** Ja, höchstens: Von der Vergütung
    (7,79 Euro je Stunde nach § 52 Abs 1 StVG in der Fassung seit 1. Juli 2026, das sind 1 246,40 Euro) werden 75 vH als Vollzugskostenbeitrag abgezogen (§ 32 Abs 2 StVG, 934,80 Euro), von dem Rest geht noch der
    Anteil am Arbeitslosenversicherungsbeitrag ab (hier mit null angenommen); den Rest bekomme ich je zur Hälfte als Hausgeld (155,80 Euro, damit kann ich einkaufen) und als Rücklage (155,80 Euro, die
    bekomme ich bei der Entlassung; § 54 Abs 1 StVG). Die Verordnung BGBl. II Nr. 340/2025 nennt für 2026 höhere Stundensätze (8,15 Euro für leichte Hilfsarbeiten); die Materialien zur Novelle BGBl. I Nr. 43/2026
    wollen diese Beträge nicht mehr gelten lassen, entschieden ist das Verhältnis von Gesetz und Verordnung aber nicht: Lesart (siehe Dateikopf von `StVG.Arbeitsverguetung`). -/
theorem frage_arbeitsverguetung_viertel :
    verguetungCent .leichteHilfsarbeit 9600 = 124640 ∧ (abrechnung 124640 0).kostenbeitrag = 93480 ∧
    (abrechnung 124640 0).hausgeld = 15580 ∧ (abrechnung 124640 0).ruecklage = 15580 := by
  decide

/-! ## Bewährungshilfe: Anordnung -/

open AustrianLawLean.StVG.Strafzeit AustrianLawLean.BewHG.Anordnung in
/-- **Frage:** Ich werde nach drei von sechs Jahren Freiheitsstrafe (zwei Drittel sind noch nicht erreicht) bedingt entlassen; das Gericht hält mich für unbedenklich. Kann es von der Bewährungshilfe absehen?
    **Antwort:** Nein, bei einer mehr als fünfjährigen Freiheitsstrafe ist Bewährungshilfe stets anzuordnen (§ 50 Abs 2 Z 3 StGB), zumindest für das erste Jahr nach der Entlassung (Abs 3); ein Absehen kennt das Gesetz nur
    in den Fällen der Z 1 bis 2 (Entlassung vor zwei Dritteln, Tat vor dem 21. Lebensjahr), und selbst dort nur, wenn das Gericht annimmt, dass ich auch ohne Anordnung keine weiteren strafbaren Handlungen begehe. Wer
    gleichzeitig Z 1 und Z 3 erfüllt, fällt im Modell unter die strengere Regel (Lesart). -/
theorem frage_bewaehrungshilfe_ueber_fuenf_jahre :
    let e : Entlassung := { strafe := .zeitlich { monate := 72 }, vorZweiDrittel := true }
    anordnung e true false = .anzuordnen ∧ pflicht e = .stets := by
  decide

/-! ## Haftantritt verschieben -/

open AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende AustrianLawLean.StVG.Aufschub in
/-- **Frage:** Ich habe eine Freiheitsstrafe von zwölf Monaten bekommen, ohne die Arbeit wäre mein Betrieb in Gefahr. Kann ich den Antritt verschieben? **Antwort:** Ja, ein Aufschub von höchstens einem Jahr
    kommt in Betracht, wenn ich ihn beantrage und er für mein Fortkommen oder den Betrieb zweckmäßiger ist als der sofortige Antritt (§ 6 Abs 1 Z 2 StVG). Ich darf außerdem nicht als besonders gefährlich gelten
    und keine Unterbringung darf angeordnet sein. Über den Antrag entscheidet der Vorsitzende (Einzelrichter) des Gerichtes, das verurteilt hat (§ 7 Abs 1); dort stelle ich ihn, am besten sofort und noch vor der Aufnahme
    in die Anstalt. Ob der Aufschub zweckmäßiger ist, entscheidet das Gericht; hier ist angenommen, dass es das bejaht und mich nicht für gefährlich hält. Der Höchstzeitraum läuft ab dem Tag, an dem ich ohne
    Aufschub hätte antreten müssen (etwa 4. Jänner 2027: bis 4. Jänner 2028). Der Antrag allein stoppt den Antritt nicht in jedem Fall: Die Aufforderung zum Antritt wird bis zur Entscheidung nur gehemmt, wenn nicht sofort
    entschieden werden kann, der Antrag nicht offenbar aussichtslos ist und kein sofortiger Vollzug nötig ist (§ 7 Abs 3 StVG). -/
theorem frage_haftantritt_verschieben :
    aufschubNachAbs1 ⟨2027, 1, 4⟩ .nein false { monate := 12 } .verurteilter (.zweckmaessig .ja) = some .ja
      ∧ hoechstdauer .neu (.zweckmaessig .ja) .wirtschaftsbetrieb .nein = .monate 12
      ∧ aufschubHoechstBis ⟨2027, 1, 4⟩ (.monate 12) = some (.am (tagNr 2028 1 4))
      ∧ vorlaeufigHemmen false false .nein .nein = .ja ∧ vorlaeufigHemmen false false .nein .ja = .nein ∧ vorlaeufigHemmen true false .nein .nein = .nein := by
  decide +kernel

/-! ## Schwanger vor dem Haftantritt -/

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.StVG.Aufschub in
/-- **Frage:** Ich bin schwanger und soll meine Strafe antreten. Was gilt? **Antwort:** Die Einleitung des Vollzuges ist aufzuschieben bis zum Ablauf der sechsten Woche nach der Entbindung, und darüber hinaus,
    solange das Kind in meiner Pflege ist, höchstens bis ein Jahr nach der Entbindung (§ 5 Abs 2 StVG). Verlange ich den Antritt selbst, wird eingeleitet, wenn weder meine Gesundheit noch die des Kindes gefährdet
    ist und der Vollzug durchführbar ist. Ausnahme: Bei besonderer Gefährlichkeit, angeordneter Unterbringung oder einer Strafe über drei Jahre mit Fluchtverdacht kann statt des Aufschubs eine Haft vollzogen werden
    (§ 5 Abs 3 StVG; hier ist angenommen, dass das nicht zutrifft). Ich wende mich an das Gericht, das verurteilt hat. Beispiel: Entbindung am 10. Jänner 2027, das Kind ist bei mir: Aufschub bis 10. Jänner 2028. -/
theorem frage_schwanger_haftantritt :
    aufschubNachAbs2 ⟨2026, 12, 1⟩ true none false false .nein .ja = .ja
      ∧ aufschubNachAbs2 ⟨2028, 1, 10⟩ false (some ⟨2027, 1, 10⟩) true false .nein .ja = .ja
      ∧ aufschubNachAbs2 ⟨2028, 1, 11⟩ false (some ⟨2027, 1, 10⟩) true false .nein .ja = .nein
      ∧ haftStattStrafe { monate := 12 } ⟨.ja, .nein, .nein, .nein, false, .ja, .ja⟩ = .nein
      ∧ haftStattStrafe { monate := 12 } ⟨.ja, .ja, .nein, .nein, false, .ja, .ja⟩ = .ja
      ∧ haftStattStrafe { monate := 12 } ⟨.ja, .nein, .nein, .nein, true, .ja, .ja⟩ = .ja
      ∧ haftStattStrafe { monate := 37 } ⟨.ja, .nein, .nein, .ja, false, .ja, .ja⟩ = .ja := by
  decide +kernel

/-! ## Welches Gefängnis -/

open AustrianLawLean.StVG.Anstalten in
/-- **Frage:** In welches Gefängnis komme ich? Meine Strafe beträgt zwölf Monate, ich wohne im Sprengel des Landesgerichtes Steyr und bin nicht in Haft. **Antwort:** Bei zwölf Monaten (bis achtzehn Monate) kommen
    das Gefangenenhaus eines Landesgerichtes oder eine Strafvollzugsanstalt in Frage (§ 9 Abs 2 StVG). Für das Gefangenenhaus gilt der Wohnsitz; für den Sprengel Steyr ist Linz zuständig (§ 9 Abs 4). Die Anstalt
    steht in der Aufforderung zum Strafantritt (Lesart, VwGH 2011/01/0233). Eine Änderung kann ich beim Bundesministerium für Justiz beantragen, etwa wenn sie meine Wiedereingliederung fördert (§ 10 Abs 1 Z 2). -/
theorem frage_welche_anstalt :
    zulaessigeAnstalten { monate := 12 } = [.gefangenenhaus, .strafvollzugsanstalt]
      ∧ zustaendigesGefangenenhaus none (some .steyr) none none (.anderer "Wels") = .linz := by
  decide

/-! ## Arbeit in der Haft -/

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.StVG.Arbeitspflicht in
/-- **Frage:** Ich verbüße in Österreich eine Freiheitsstrafe. Muss ich arbeiten? **Antwort:** Ja, wenn ich arbeitsfähig bin (§ 44 Abs 1 StVG), und die zugewiesene Arbeit habe ich zu verrichten. Zu Arbeiten mit Lebensgefahr oder
    der Gefahr eines schweren Gesundheitsschadens darf ich nicht herangezogen werden (§ 44 Abs 2). Ob ich arbeitsfähig bin und ob eine Arbeit so gefährlich ist, wird im Einzelfall beurteilt; hier ist es vorgegeben.
    Wichtig: Ich verweigere die zugewiesene Arbeit nicht, auch wenn ich aus gesundheitlichen Gründen Bedenken habe. Stattdessen stelle ich ein Ansuchen oder erhebe eine Beschwerde (§§ 119, 120 StVG); eine Weigerung kann als
    Ordnungswidrigkeit bestraft werden. Für Untersuchungshäftlinge gilt anderes, das ist hier nicht beantwortet. Stand: 23. Dezember 2026. -/
theorem frage_arbeitspflicht :
    arbeitspflichtig true .ja = .besteht ∧ zugewieseneArbeitZuVerrichten true true .nein .nein = .besteht
      ∧ zugewieseneArbeitZuVerrichten true true .ja .nein = .ausgeschlossen := by
  decide

/-! ## Aufenthalt im Freien -/

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.StVG.VerpflegungKleidungHaftraum in
/-- **Frage:** Ich bin in Österreich in Strafhaft. Wie lange darf ich täglich ins Freie? **Antwort:** Wer nicht im Freien arbeitet, hat täglich ein Recht auf eine Stunde im Freien, wenn es die Witterung nicht ausschließt (§ 43 StVG). Wer im Freien
    arbeitet, hat dieses Recht an arbeitsfreien Tagen. Länger ist der Aufenthalt, wenn der Dienst und die Ordnung der Anstalt das ohne Beeinträchtigung zulassen. Stand: 23. Dezember 2026. Wird mir die Stunde
    verweigert, kann ich mich beschweren (§ 120 StVG). -/
theorem frage_stunde_im_freien :
    stundeImFreienRecht ⟨2026, 12, 23⟩ .nein false false = some .besteht ∧ aufenthaltMinuten = 60
      ∧ stundeImFreienRecht ⟨2026, 12, 23⟩ .nein true true = some .besteht := by
  decide

/-! ## Eigengeld in der Haft -/

open AustrianLawLean.StVG.Verwahrnisse AustrianLawLean.EO.Existenzminimum in
/-- **Frage:** Bei meiner Aufnahme in eine österreichische Justizanstalt wurden 2 000 Euro als Eigengeld verwahrt. Kann ein Gläubiger alles pfänden? **Antwort:** In der Regel nicht. Geschützt ist der Teil bis zum allgemeinen
    Grundbetrag des Existenzminimums (§ 41 Abs 3 StVG mit § 291a Abs 1 EO). Mit dem Richtsatz 2026 von 1 308,39 Euro sind 1 308 Euro geschützt und 692 Euro pfändbar (er wird jährlich neu festgesetzt). Anders ist es beim
    Ersatz für vorsätzlich verursachte Schäden am Anstaltsgut: dafür kann alles gepfändet werden. Daneben kann der Bund das verwahrte Geld zur Sicherung eines Ersatzanspruchs zurückbehalten (§ 32a Abs 3 StVG; über einen
    Verzicht entscheidet der Anstaltsleiter); das ist hier nicht gerechnet. Bei einer Pfändung hole ich Rechtsberatung ein. Stand: 23. Dezember 2026. -/
theorem frage_eigengeld_pfaendung :
    pfaendbarEigengeldCent ⟨2026, 12, 23⟩ richtsatz2026 200000 .anderer = some 69200
      ∧ geschuetztesEigengeldCent richtsatz2026 200000 = 130800
      ∧ pfaendbarEigengeldCent ⟨2026, 12, 23⟩ richtsatz2026 200000 .vorsaetzlicherSchadenAnstaltsgut = some 200000 := by
  decide

/-! ## Briefe in der Haft -/

open AustrianLawLean.StVG.Briefverkehr in
/-- **Frage:** Ich bin in Österreich in Strafhaft. Darf die Anstalt meine Briefe lesen? **Antwort:** Das hängt davon ab, an wen oder von wem. Gewöhnliche Briefe dürfen stichprobenweise gelesen werden (§ 90 Abs 1 StVG). Briefe von meinem Anwalt
    darf die Anstalt nur in meiner Gegenwart und nur bei einem begründeten Verdacht öffnen und nur dann lesen, wenn der Inhalt eine Gefahr für die Sicherheit oder eine Straftat befürchten lässt (§ 90b Abs 3). Ohne Verdacht also nicht.
    Praktisch: Briefe an Gericht, Behörde, Volksanwaltschaft oder Rechtsbeistand kann ich verschlossen und mit meinem richtigen Absender zur Absendung geben (§ 90b Abs 1). Was diese öffentlichen Stellen mir schreiben, darf nur in meiner Gegenwart und nur bei einem Verdacht geöffnet werden.
    Ob meine eigenen Briefe an eine öffentliche Stelle nach dem Öffnen gelesen werden dürfen, ist nicht klar geregelt. -/
theorem frage_briefe_lesen :
    lesenNachParagraph90 .sonstige .eingehend true ⟨.nein, .nein, .nein, .nein⟩ true true .nein .nein = .besteht
      ∧ oeffnen .rechtsbeistand .eingehend true true ⟨.nein, .nein, .nein, .nein⟩ = .ausgeschlossen
      ∧ lesenNachParagraph90 .rechtsbeistand .eingehend true ⟨.nein, .nein, .nein, .nein⟩ true true .nein .nein = .ausgeschlossen
      ∧ verschlossenAbsenden .oeffentlicheStelle true = .besteht ∧ verschlossenAbsenden .rechtsbeistand true = .besteht
      ∧ oeffnen .oeffentlicheStelle .eingehend true true ⟨.nein, .nein, .nein, .nein⟩ = .ausgeschlossen
      ∧ lesenNachParagraph90 .oeffentlicheStelle .ausgehend true ⟨.nein, .nein, .nein, .nein⟩ true true .nein .nein = .offen := by
  decide

/-! ## Kind in der Haft -/

open AustrianLawLean.StVG.SchwangerschaftUndKind in
/-- **Frage:** Ich verbüße in Österreich eine Strafe und habe ein Baby (geboren am 10. März 2027). Darf es bei mir bleiben? **Antwort:** Als Mutter: Wenn ich das Recht auf Pflege und Erziehung habe und kein Nachteil für das Kind zu befürchten ist, darf ich es
    bis zu seinem zweiten Geburtstag bei mir behalten (§ 74 Abs 2 StVG). Als Vater: § 74 gibt mir kein solches Recht, die Regel nennt nur ‚Weibliche Strafgefangene‘. Danach nur, wenn der Anstaltsleiter es erlaubt, die Anstalt dafür eingerichtet ist und am zweiten Geburtstag höchstens noch ein Jahr Strafe offen ist, längstens bis zum dritten
    Geburtstag; einen Anspruch darauf habe ich nicht. -/
theorem frage_kind_bei_der_mutter :
    kindBeiSichBehalten true true .nein ⟨2027, 3, 10⟩ ⟨2028, 6, 1⟩ = .besteht
      ∧ kindBeiSichBehalten true true .nein ⟨2027, 3, 10⟩ ⟨2029, 3, 10⟩ = .ausgeschlossen
      ∧ kindBeiSichBehalten false true .nein ⟨2027, 3, 10⟩ ⟨2028, 6, 1⟩ = .ausgeschlossen := by
  decide +kernel

/-! ## Arbeitsunfall in der Haft -/

open AustrianLawLean.StVG.Unfallrente AustrianLawLean.StVG.Unfallfuersorge in
/-- **Frage:** Ich hatte bei der Arbeit in einer österreichischen Justizanstalt einen Unfall und kann seither schlechter arbeiten. Bekomme ich eine Rente? **Antwort:** Ab der Entlassung ja, wenn ich den Unfall nicht selbst vorsätzlich
    herbeigeführt habe, die Erwerbsfähigkeit um mindestens 20 Prozent und länger als drei Monate gemindert ist und das nach der Entlassung noch andauert (§ 79 Abs 1 StVG). Praktisch: Über die Leistungen entscheidet das Justizministerium (§ 84 Abs 1) mit Bescheid. Für das Verfahren gelten dem Sinne nach die Regeln des ASVG für die Unfallversicherung (§ 84 Abs 2);
    gegen den Bescheid führt der Weg daher zur Klage beim Arbeits- und Sozialgericht (vgl. OGH 10ObS62/16i). Die Frist dafür steht im Bescheid. -/
theorem frage_unfallrente_nach_haft :
    anspruchAufRente (unfallfuersorgeUnfall .beiDerArbeit .nein) 30 ⟨2027, 1, 10⟩ ⟨2027, 7, 1⟩ true true = .besteht
      ∧ anspruchAufRente (unfallfuersorgeUnfall .beiDerArbeit .ja) 30 ⟨2027, 1, 10⟩ ⟨2027, 7, 1⟩ true true = .ausgeschlossen
      ∧ anspruchAufRente (unfallfuersorgeUnfall .beiDerArbeit .nein) 30 ⟨2027, 1, 10⟩ ⟨2027, 7, 1⟩ false true = .ausgeschlossen
      ∧ anspruchAufRente (unfallfuersorgeUnfall .beiDerArbeit .nein) 15 ⟨2027, 1, 10⟩ ⟨2027, 7, 1⟩ true true = .ausgeschlossen := by
  decide +kernel

/-! ## Beschwerde: wie lange Zeit -/

open AustrianLawLean.StVG.Beschwerde AustrianLawLean.Grundlagen in
/-- **Frage:** Ich bin in Österreich in Strafhaft. Am 4. Jänner 2027 wurde mir eine Entscheidung mündlich verkündet, mit der ich nicht einverstanden bin. Wie lange habe ich für die Beschwerde? **Antwort:** Vierzehn Tage, hier bis
    18. Jänner 2027 (§ 120 Abs 2 StVG). Verlange ich bis spätestens am dritten Tag nach der Verkündung (7. Jänner) eine schriftliche Ausfertigung, beginnt die Frist erst, wenn sie mir zugestellt wird: bei Zustellung am 20. Jänner bis 3. Februar.
    Verlange ich sie erst am 8. Jänner, bleibt es beim 18. Jänner. Praktisch: Ich schreibe die Beschwerde oder sage sie zur festgesetzten Tageszeit dem zuständigen Bediensteten, nenne, was ich anfechte, und warum. Nicht verzichten, wenn ich noch überlege. Stand: 23. Dezember 2026. -/
theorem frage_beschwerdefrist :
    let t := fun (j m d : Nat) => Datum.toTag ⟨j, m, d⟩
    beschwerdefristEnde Fristende.argKalender (.verkuendet (t 2027 1 4) none none) = some (.letzterTag (t 2027 1 18))
      ∧ beschwerdefristEnde Fristende.argKalender (.verkuendet (t 2027 1 4) (some (t 2027 1 7)) (some (t 2027 1 20))) = some (.letzterTag (t 2027 2 3))
      ∧ beschwerdefristEnde Fristende.argKalender (.verkuendet (t 2027 1 4) (some (t 2027 1 8)) none) = some (.letzterTag (t 2027 1 18)) := by
  decide +kernel

/-! ## Telefonat mit dem Anwalt -/

open AustrianLawLean.StVG.BesuchsueberwachungTelefonie AustrianLawLean.StVG.Briefverkehr in
/-- **Frage:** Ich bin in Österreich in Strafhaft. Darf die Anstalt mithören, wenn ich mit meiner Anwältin oder meinem Anwalt telefoniere? **Antwort:** Nein, den Inhalt von Gesprächen mit dem Rechtsbeistand darf sie nicht überwachen (§ 96a StVG), ebenso bei Gesprächen mit den dort genannten Behörden und Betreuungsstellen.
    Bei anderen Gesprächen kann sie auf die Überwachung verzichten, wenn keine Bedenken bestehen. Seit 1. November 2026 sind mir Sprach- und Videotelefonate zu ermöglichen; ein Verbot im Einzelfall (§ 86 Abs 2) bleibt möglich. Außer diesem Verbot gibt es Grenzen: In der besonders gesicherten Zelle oder bei Fesselung oder Fixierung bin ich grundsätzlich von Sprach- und Videotelefonie ausgeschlossen, der Anstaltsleiter kann sie im Einzelfall gewähren (§ 103 Abs 3); im Hausarrest entfällt das Recht darauf, soweit es nicht im Straferkenntnis aufrechterhalten wird (§ 114 Abs 2; ob das auch für die Anwältin oder den Anwalt gilt, ist offen). Praktisch: Werde ich trotzdem abgehört, kann ich mich binnen vierzehn Tagen ab dem Tag, an dem ich davon erfahre, beschweren, außer bei Gefahr im Verzug aber frühestens am Tag danach (§ 120 Abs 2 StVG). Stand: 23. Dezember 2026. -/
theorem frage_telefon_anwalt :
    telefonInhaltUeberwachungVerboten ⟨2026, 12, 23⟩ .rechtsbeistand = some .besteht
      ∧ telefonInhaltUeberwachungVerboten ⟨2026, 12, 23⟩ .sonstige = some .nichtGeregelt
      ∧ telefonieZuErmoeglichen ⟨2026, 12, 23⟩ true .nein = some .besteht
      ∧ telefonVerzichtAufUeberwachung ⟨2026, 12, 23⟩ .sonstige .nein = some .besteht
      ∧ telefonVerzichtAufUeberwachung ⟨2026, 12, 23⟩ .sonstige .ja = some .ausgeschlossen
      ∧ StVG.Sicherheitsmassnahmen.vomVerkehrAusgeschlossen ⟨2026, 12, 23⟩ .gesicherteZelle true = some .besteht
      ∧ StVG.Ordnungsstrafen.rechtEntfaelltImHausarrest ⟨2026, 12, 23⟩ false false = some .besteht
      ∧ StVG.Ordnungsstrafen.bleibtUnberuehrtImHausarrest ⟨2026, 12, 23⟩ .telefonieSprachOderVideo .rechtsbeistand = some .offen
      ∧ StVG.Beschwerde.beschwerdeOhneEntscheidungRechtzeitig Grundlagen.Fristende.argKalender (Grundlagen.Datum.toTag ⟨2027, 1, 11⟩) (Grundlagen.Datum.toTag ⟨2027, 1, 11⟩) .nein = some .nein
      ∧ StVG.Beschwerde.beschwerdeOhneEntscheidungRechtzeitig Grundlagen.Fristende.argKalender (Grundlagen.Datum.toTag ⟨2027, 1, 11⟩) (Grundlagen.Datum.toTag ⟨2027, 1, 25⟩) .nein = some .ja := by
  decide +kernel

/-! ## Verstoß gegen die Anstaltsordnung: Strafen -/

open AustrianLawLean.StVG.Ordnungsstrafen in
/-- **Frage:** Ich habe in Strafhaft gegen eine Regel verstoßen. Welche Strafen gibt es? **Antwort:** Das Gesetz kennt nur den Verweis, die Beschränkung oder Entziehung von Vergünstigungen, die Beschränkung oder Entziehung bestimmter Rechte (etwa Hausgeld, Fernsehen, Briefe, Telefon, Besuch), die Geldbuße bis 200 Euro und den Hausarrest (§ 109 StVG). Brief, Telefon und Besuch dürfen nur wegen eines Missbrauchs gerade dieses Rechtes beschränkt werden,
    und der Verkehr mit Anwalt, Behörden und Betreuungsstellen bleibt von solchen Strafen unberührt (§ 112 Abs 1 und 4). Vorbehalt Hausarrest: Während des Hausarrests entfallen die Rechte, soweit sie nicht im Straferkenntnis aufrechterhalten werden (§ 114 Abs 2); ob der Schutz für Anwalt, Behörden und Betreuungsstellen auch dann gilt, lässt das Gesetz offen. Hausarrest nur, wenn erschwerende Umstände überwiegen, seit 1. November 2026 höchstens zwei Wochen (§ 114). Praktisch: Im Ordnungsstrafverfahren werde ich gehört (§ 116); gegen das Straferkenntnis kann ich mich beschweren, gegen eine Ordnungsstrafverfügung ohne Verfahren Einspruch erheben (§ 116a), beides binnen vierzehn Tagen (§ 120 Abs 2). Stand: 23. Dezember 2026. -/
theorem frage_ordnungsstrafen :
    geldbusseZulaessig ⟨2026, 12, 23⟩ 20000 = some .nichtAusgeschlossen ∧ geldbusseZulaessig ⟨2026, 12, 23⟩ 20001 = some .ausgeschlossen
      ∧ strafeImKatalog ⟨2026, 12, 23⟩ .andere = some .ausgeschlossen
      ∧ bleibtUnberuehrt ⟨2026, 12, 23⟩ .telefonieSprachOderVideo .rechtsbeistand = some .besteht
      ∧ bleibtUnberuehrtImHausarrest ⟨2026, 12, 23⟩ .telefonieSprachOderVideo .rechtsbeistand = some .offen
      ∧ entzugNurBeiMissbrauch ⟨2026, 12, 23⟩ .videotelefonie .nein = some .ausgeschlossen
      ∧ entzugNurBeiMissbrauch ⟨2026, 12, 23⟩ .besuchsempfang .nein = some .ausgeschlossen
      ∧ entzugNurBeiMissbrauch ⟨2026, 12, 23⟩ .briefverkehr .nein = some .ausgeschlossen
      ∧ hausarrestHoechstmass ⟨2026, 12, 1⟩ ⟨2026, 12, 23⟩ .offen = some (.tage 14)
      ∧ StVG.Beschwerde.beschwerdefristEnde Grundlagen.Fristende.argKalender (.zugestellt (Grundlagen.Datum.toTag ⟨2027, 1, 4⟩)) = some (.letzterTag (Grundlagen.Datum.toTag ⟨2027, 1, 18⟩))
      ∧ StVG.Beschwerde.einspruchNachFrist Grundlagen.Fristende.argKalender ⟨2027, 1, 18⟩ .ja (Grundlagen.Datum.toTag ⟨2027, 1, 4⟩) (Grundlagen.Datum.toTag ⟨2027, 1, 18⟩) false = some .ordnungsstrafverfahrenEinleiten
      ∧ StVG.Beschwerde.einspruchNachFrist Grundlagen.Fristende.argKalender ⟨2027, 1, 19⟩ .ja (Grundlagen.Datum.toTag ⟨2027, 1, 4⟩) (Grundlagen.Datum.toTag ⟨2027, 1, 19⟩) false = some .verfuegungVollziehen := by
  decide +kernel

/-! ## Einzelhaft -/

open AustrianLawLean.StVG.Unterbringungsformen in
/-- **Frage:** Ich bin in Strafhaft und seit 1. September 2026 allein, bei Tag und in der Nacht. Wie lange darf man mich gegen meinen Willen so halten? **Antwort:** Ohne Gericht höchstens vier Wochen, gleich, aus welchem Grund man allein untergebracht ist.
    Länger nur, wenn das Vollzugsgericht es auf Antrag der Anstaltsleitung anordnet und dabei auch die Dauer festlegt (§ 125 Abs 2 StVG). Mehr als sechs Monate gehen nur, wenn ich es selbst verlange und der Anstaltsarzt zustimmt.
    Besucht mich niemand, muss mindestens einmal am Tag jemand nach mir sehen. Praktisch: Den Beginn aufschreiben. Gegen die Anhaltung kann ich mich beschweren (§ 120 StVG), schriftlich oder zur festgesetzten Zeit mündlich bei dem zuständigen Vollzugsbediensteten; dabei kann eine Rechtsberatung helfen. -/
theorem frage_einzelhaft_dauer :
    fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 9, 21⟩ true false false none = some .nichtAusgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 10, 5⟩ true false false none = some .ausgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 10, 5⟩ true false false (some ⟨2026, 11, 1⟩) = some .nichtAusgeschlossen := by
  decide

/-! ## Anhörung vor der bedingten Entlassung -/

open AustrianLawLean.StVG.Anhoerung in
/-- **Frage:** Ich habe zum ersten Mal selbst verlangt, angehört zu werden, bevor über meine bedingte Entlassung entschieden wird. Darf das Gericht ohne Anhörung ablehnen? **Antwort:** Nein. Ohne Anhörung darf es dann nur entscheiden, wenn es mich entlässt (§ 152a Abs 1 StVG).
    Wer nur die Entlassung beantragt und keine Anhörung verlangt, hat diesen Schutz nicht: Dann darf sie auch bei einer Ablehnung unterbleiben, wenn sie nach den Umständen nicht nötig erscheint. Praktisch: Die Anhörung ausdrücklich verlangen, am besten schriftlich gemeinsam mit dem Antrag auf bedingte Entlassung; entschieden wird vom Vollzugsgericht (§ 152 Abs 1 StVG).
    Bei einer Strafe bis 18 Monate gilt das seit 1. Jänner 2026 sinngemäß auch (§ 153 StVG). Wird die Entscheidung mündlich verkündet und will ich mich wehren, muss ich die Beschwerde **innerhalb von drei Tagen** anmelden. -/
theorem frage_anhoerung_bedingte_entlassung :
    anhoerungPflicht true .ja .nein = .besteht ∧ anhoerungPflicht true .ja .ja = .nichtGeregelt ∧ anhoerungPflicht true .nein .ja = .besteht
      ∧ anhoerungPflicht false .ja .nein = .nichtGeregelt := by
  decide

/-! ## Opfer: Entlassung erfahren -/

open AustrianLawLean.StVG.Entlassung in
/-- **Frage:** Ich bin Opfer einer Straftat. Erfahre ich, wann der Täter entlassen wird oder die Anstalt unbewacht verlassen darf? **Antwort:** Ja, wenn ich es beantragt habe (§ 149 Abs 5 StVG); das gilt auch bei Hausarrest (§ 156b Abs 4) und im Maßnahmenvollzug (§ 167 Abs 1).
    Dann muss man mich sofort verständigen, wenn der Täter die Anstalt erstmals unbewacht verlassen darf oder verlässt und wenn er entlassen wird oder die Entlassung bevorsteht, samt Weisungen zu meinem Schutz. Praktisch: Früh und schriftlich beantragen, mit aktueller Adresse.
    Bei wem man den Antrag stellt, sagt diese Regel nicht; die Verständigung veranlasst die Anstaltsleitung, daher liegt das Schreiben an sie nahe. Eine Opferschutzeinrichtung kann dabei helfen. -/
theorem frage_opfer_verstaendigung :
    opferVerstaendigen ⟨2026, 12, 23⟩ true true .erfolgteEntlassung = some .besteht
      ∧ opferVerstaendigen ⟨2026, 12, 23⟩ true false .erfolgteEntlassung = some .nichtGeregelt := by
  decide +kernel

/-! ## Therapie nach der bedingten Entlassung -/

open AustrianLawLean.StVG.Nachbetreuung in
/-- **Frage:** Ich werde bedingt entlassen und muss eine Therapie machen, die ich nicht bezahlen kann. Wer zahlt? **Antwort:** Das Gericht kann die Therapie so anordnen, dass sie nichts kostet, wenn sie jemand durchführt, der sich dem
    Justizministerium dazu verpflichtet hat. Sonst muss der Bund die Kosten ganz oder teilweise übernehmen, wenn ich keinen Anspruch aus der Krankenversicherung habe und das Zahlen mein Fortkommen erschweren würde (§ 179a Abs 1 und 2 StVG).
    Dabei zählt auch mein Vermögen, und mehr als die Versicherung für öffentlich Bedienstete zahlen würde, gibt es grundsätzlich nicht. Praktisch: Schon bei der Entscheidung über die Entlassung beim Gericht die Kostenübernahme beantragen und
    Einkommen und Vermögen belegen. -/
theorem frage_therapie_kosten :
    bundUebernimmt ⟨2026, 12, 23⟩ true true .nein .ja = some .besteht ∧ bundUebernimmt ⟨2026, 12, 23⟩ true true .ja .ja = some .ausgeschlossen
      ∧ unentgeltlicheWeisung ⟨2026, 12, 23⟩ true .psychotherapeut true = some .besteht := by
  decide

/-! ## Jemandem in Haft etwas zukommen lassen -/

open AustrianLawLean.StVG.UnerlaubterVerkehr in
/-- **Frage:** Darf ich einem Freund in Haft heimlich Geld oder Sachen zustecken? **Antwort:** Nein. Wer das vorsätzlich und in ungesetzlicher Weise tut, begeht mindestens eine Verwaltungsübertretung mit Geldstrafe bis 1.000 Euro, im Wiederholungsfall bis
    2.000 Euro; schon der Versuch ist strafbar. Ist die Tat zugleich eine gerichtlich strafbare Handlung (etwa bei Suchtmitteln), gilt das Strafgesetz (§ 180a StVG). Das gilt auch für heimliche Nachrichten. Praktisch: Geld, Pakete und Briefe
    nur auf den von der Anstalt vorgesehenen Wegen schicken. -/
theorem frage_zustecken_in_haft :
    uebertretung ⟨2026, 12, 23⟩ .nein .ja .ja .nein .ja .ja .strafgefangener = some .besteht
      ∧ geldstrafeHoechstCent ⟨2026, 12, 23⟩ false = some 100000 ∧ geldstrafeHoechstCent ⟨2026, 12, 23⟩ true = some 200000 := by
  decide

/-! ## Wie oft wird die Unterbringung geprüft? -/

open AustrianLawLean.StGB.VorbeugendeMassnahmen AustrianLawLean.StVG.MassnahmenVerweisung in
/-- **Frage:** Ich bin in einer vorbeugenden Maßnahme. Wie oft prüft das Gericht, ob sie noch nötig ist? **Antwort:** Mindestens einmal im Jahr, in der Entwöhnungsanstalt mindestens alle sechs Monate (§ 25 StGB). Persönlich angehört werden muss ich
    vor der Entscheidung über die bedingte Entlassung mindestens einmal innerhalb von zwei Jahren (§§ 167, 170 und 178 StVG). Praktisch: Ich kann selbst um die Entlassung oder eine Anhörung ansuchen und mich dabei anwaltlich beraten lassen. -/
theorem frage_pruefung_der_unterbringung :
    pruefungsabstandMonate .forensisch = 12 ∧ pruefungsabstandMonate .entwoehnung = 6 ∧ pruefungsabstandMonate .rueckfall = 12
      ∧ anhoerungNoetig AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ = some .besteht := by
  decide +kernel

end AustrianLawLean.Fragen.Strafvollzug
