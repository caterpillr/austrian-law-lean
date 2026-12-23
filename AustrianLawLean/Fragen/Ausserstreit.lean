import AustrianLawLean.AussStrG.Vertretung
import AustrianLawLean.AussStrG.Verfahrensfuehrung
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.AussStrG.Revisionsrekurs
import AustrianLawLean.AussStrG.Kostenersatz
import AustrianLawLean.AussStrG.Eheverfahren
import AustrianLawLean.AussStrG.Obsorgeverfahren
import AustrianLawLean.AussStrG.VorlaeufigeMassnahmenKjht
import AustrianLawLean.AussStrG.ErwachsenenschutzVerfahrensrechte
import AustrianLawLean.AussStrG.Pflegschaftsrechnung
import AustrianLawLean.AussStrG.ErwachsenenvertretungKontrolle
import AustrianLawLean.ABGB.ErwachsenenvertreterPflichten
import AustrianLawLean.AussStrG.ErwachsenenvertretungAenderung

/-!
# Fragen: Verfahren außer Streitsachen

Beispielfragen an die Module des AußStrG. Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Ausserstreit

open AustrianLawLean.AussStrG.Vertretung in
/-- **Frage:** Brauche ich im Außerstreitverfahren einen Anwalt?
    **Antwort:** Vor dem Erstgericht und im Rekurs darfst du selbst auftreten (§ 4 Abs 1 AußStrG). Für den Revisionsrekurs zum Obersten Gerichtshof musst du dich
    vertreten lassen (§ 6 Abs 1 und 2): bei Verfahren, in denen Parteien gegeneinander Anträge stellen können, durch einen Rechtsanwalt; in allen anderen Verfahren
    (etwa Erwachsenenvertretung, Verlassenschaft, Grundbuch) genügt auch ein Notar. Lässt du dich im Rekurs vertreten, dann ebenso nur durch Rechtsanwalt bzw. Notar. Annahme: Die angefochtene Entscheidung erging ab 1. Juli 2018; einzelne Gesetze
    (etwa das Mietrechtsgesetz) regeln die Vertretung anders. Praktisch: Kannst du dir keinen Anwalt leisten, beantrage Verfahrenshilfe innerhalb der Rechtsmittelfrist
    (§ 7 Abs 2 AußStrG). -/
theorem frage_anwalt_ausserstreit :
    selbstHandeln .erste = .besteht ∧ selbstHandeln .rekurs = .besteht ∧
    vertretungspflichtAm ⟨2026, 12, 1⟩ .revisionsrekurs false = some .besteht ∧
    vertreterBefugt6 .rekurs (.sonstiges true) .notar = .ausgeschlossen ∧ vertreterBefugt6 .rekurs .annahme .andere = .ausgeschlossen := by
  decide

open AustrianLawLean.AussStrG.Verfahrensfuehrung in
/-- **Frage:** Das Gericht fordert mich auf, mich zum Antrag zu äußern. Was passiert, wenn ich nicht reagiere?
    **Antwort:** Dann darf das Gericht annehmen, dass du gegen die Angaben der anderen Seite nichts einwendest (§ 17 AußStrG), wenn die Frist abgelaufen ist, die
    Aufforderung wie eine Klage zugestellt wurde und darauf hingewiesen hat. Es muss das nicht. Die Annahme reicht nur für konkrete Behauptungen,
    die nicht widerlegt sind; ob der Antrag auch berechtigt ist, prüft das Gericht trotzdem. Praktisch: Antworte innerhalb der Frist und zu **jedem** Punkt: Wozu du nichts
    sagst, das kann als zugestanden gelten, auch wenn du anderes bestritten hast (OGH RS0114222). Hast du die Frist versäumt, ohne grob fahrlässig zu sein, kann eine
    Wiedereinsetzung in den vorigen Stand helfen (§ 21 AußStrG, § 146 Abs 1 ZPO; nicht, wenn der Nachteil durch ein Rechtsmittel oder einen neuen Antrag abgewendet
    werden kann); im Rekurs kannst du die Äußerung nicht nachholen (OGH RS0120657). -/
theorem frage_nicht_geaeussert :
    einwendungsverzicht musterSaeumnis = .besteht ∧ einwendungsverzicht { musterSaeumnis with heute := 100 } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with wieKlageZugestellt := false } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with bestritten := true } = .ausgeschlossen := by
  decide

open AustrianLawLean.AussStrG.Rekurs AustrianLawLean.AussStrG.Revisionsrekurs AustrianLawLean.Grundlagen.Fristende AustrianLawLean.AVG.Fristen in
/-- **Frage:** Wie lange habe ich Zeit, einen Beschluss des Außerstreitgerichts zu bekämpfen?
    **Antwort:** Für den Rekurs vierzehn Tage ab dem Tag, an dem dir die schriftliche Ausfertigung zugestellt wurde (§ 46 Abs 1 AußStrG); auch der Revisionsrekurs hat vierzehn
    Tage (§ 65 Abs 1). Der Zustelltag zählt nicht mit; fällt das Ende auf Samstag, Sonntag, Feiertag oder Karfreitag, gilt der nächste andere Tag (§ 23 AußStrG mit § 126 ZPO).
    Die Sommerpause der Zivilprozessordnung verlängert die Frist nicht. Der Rekurs ist als Schriftsatz beim Erstgericht einzubringen; zu Protokoll erklären kannst du ihn nicht
    (§ 47 Abs 1, ebenso § 65 Abs 2). Der Revisionsrekurs braucht die Unterschrift eines Rechtsanwalts oder Notars (§ 65 Abs 3). Andere Fristen gelten etwa
    im Wohnrecht (Sachbeschluss: vier Wochen, § 37 Abs 3 Z 15 MRG), im Grundbuch (30 Tage, § 123 GBG; siehe die Fragen zum Wohnungskauf) und bei Unterbringung
    und Heimaufenthalt (14 Tage, für die Leitung 7 Tage; § 28 UbG, § 16 HeimAufG) sowie bei der Anerkennung ausländischer Adoptions- und Eheentscheidungen (ein Monat, für eine Partei im Ausland unter Umständen zwei; § 91b Abs 4, § 98 Abs 4). Beispiel: Zustellung am Freitag, 11. Dezember 2026, letzter Tag ist Montag, 28. Dezember 2026.
    Annahme: Es gilt die Grundregel; weitere Sondergesetze können andere Fristen bestimmen. Praktisch: Notiere den Zustelltag, lies die Rechtsmittelbelehrung
    und gib den Rekurs beim Erstgericht ab; wer die Frist versäumt hat, sollte sofort rechtlichen Rat holen. -/
theorem frage_rekursfrist_ausserstreit :
    rekursfristEnde46 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    revisionsrekursfristEnde65 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by
  decide

open AustrianLawLean.AussStrG.Kostenersatz in
/-- **Frage:** Muss ich dem Gegner im Außerstreitverfahren die Kosten ersetzen, wenn ich verliere?
    **Antwort:** Habt ihr entgegengesetzte Interessen verfolgt, so hat die andere Seite Anspruch auf Ersatz, soweit sie gegen dich Erfolg hatte (§ 78 Abs 2 AußStrG). Bei einem
    bezifferten Begehren werden die Barauslagen (etwa Gerichtsgebühren) nach der Erfolgsquote ersetzt, die Vertretungskosten nur in Höhe des Unterschieds der Quoten: Wer
    zu drei Vierteln gewinnt, bekommt die halben Vertretungskosten und drei Viertel der Barauslagen; bei halbem Erfolg gibt es nur halbe Barauslagen (OGH RS0126998).
    Aus Billigkeit kann das Gericht abweichen. Ohne Gegner mit entgegengesetztem Interesse trägt jede Partei ihre Vertretungskosten selbst. Keinen Kostenersatz
    gibt es etwa im Adoptionsverfahren (§ 90 Abs 2), beim Unterhalt eines minderjährigen Kindes (§ 101 Abs 2), bei Obsorge und Kontakten (§ 107 Abs 5) und in
    Verfahren über Vermögensrechte gesetzlich vertretener Personen (§ 139 Abs 2). Praktisch: Prüfe zuerst, ob dein Verfahren eine Sonderregel hat, und bringe
    gegen ein Kostenverzeichnis der anderen Seite rechtzeitig Einwendungen vor. -/
theorem frage_kosten_ausserstreit :
    ersatz78 ⟨false, true, 100000, 8000, some (1, 1), true, .nichtGeringfuegig, .nein⟩ = ⟨.ersatz 100000, .ersatz 8000⟩ ∧
    ersatz78 ⟨false, true, 100000, 8000, some (3, 4), true, .nichtGeringfuegig, .nein⟩ = ⟨.ersatz 50000, .ersatz 6000⟩ ∧
    ersatz78 ⟨false, true, 100000, 8000, some (1, 2), true, .nichtGeringfuegig, .nein⟩ = ⟨.selbstTragen, .ersatz 4000⟩ ∧
    ersatz78 ⟨false, false, 100000, 8000, some (1, 1), true, .nichtGeringfuegig, .nein⟩ = ⟨.selbstTragen, .nachAbs3⟩ ∧
    ersatz78 ⟨true, true, 100000, 8000, some (1, 1), true, .nichtGeringfuegig, .nein⟩ = ⟨.sondervorschrift, .sondervorschrift⟩ ∧
    ersatz78 ⟨false, true, 100000, 8000, some (1, 1), true, .nichtGeringfuegig, .ja⟩ = ⟨.offen, .offen⟩ := by
  decide

open AustrianLawLean.AussStrG.Eheverfahren AustrianLawLean.AussStrG.Rekurs AustrianLawLean.Grundlagen.Fristende AustrianLawLean.AVG.Fristen in
/-- **Frage:** Kann ich nach dem Scheidungstermin meinen Antrag auf einvernehmliche Scheidung noch zurückziehen?
    **Antwort:** Ja, bis der Scheidungsbeschluss rechtskräftig ist, auch wenn er schon verkündet oder zugestellt wurde (§ 94 Abs 3 AußStrG); dann wird er wirkungslos. Auch dein
    Ehegatte kann zurücknehmen. Nicht mehr geht es, wenn du nach Vorliegen der schriftlichen Vereinbarung wirksam auf Rechtsmittel und Zurückziehung verzichtet hast (OGH RS0121724), oder wenn
    beide wirksam auf Rechtsmittel verzichtet haben, denn dann ist der Beschluss schon formell rechtskräftig, auch wenn die Ehe erst mit der Zustellung aufgelöst wird (OGH 2 Ob 181/06s).
    Mit der Zurücknahme verliert nach der Rechtsprechung zum früheren Recht auch der Vergleich über die Scheidungsfolgen seine Wirksamkeit (OGH RS0106968). Stirbt ein Ehegatte vor
    Eintritt der Rechtskraft, wird der Beschluss ebenfalls wirkungslos (§ 94 Abs 3 Satz 3). Eingetragene Partner: Dasselbe gilt sinngemäß (§ 43 Abs 1 Z 2 EPG). Ein Verzicht, den du erklärt hast,
    bevor die Vereinbarung schriftlich vorlag, ist wirkungslos (§ 95 Abs 2). Ohne Verzicht wird der Beschluss erst rechtskräftig, wenn kein Rekurs mehr möglich ist; die Frist
    dafür ist vierzehn Tage ab Zustellung (§ 46 Abs 1). Beispiel: Zustellung am Freitag, 11. Dezember 2026, letzter Tag der Rekursfrist ist Montag, 28. Dezember 2026; die
    Rechtskraft hängt auch von der Zustellung an den anderen Ehegatten ab. Annahmen: Es gilt österreichisches Verfahrensrecht in der heutigen Fassung. Praktisch: Erkläre die
    Zurücknahme schriftlich oder zu Protokoll beim Erstgericht, bevor die Rechtskraft eintritt, und lies im Protokoll nach, ob du einen Verzicht erklärt hast. -/
theorem frage_scheidung_zurueckziehen :
    zuruecknahme94 (some 120) none 119 = .besteht ∧ zuruecknahme94 (some 120) (some (musterVerzicht true false)) 105 = .ausgeschlossen ∧
    zuruecknahme94 (some 120) (some (musterVerzicht false false)) 105 = .besteht ∧ zuruecknahme94 (some 120) none 121 = .ausgeschlossen ∧
    rekursfristEnde46 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by
  decide

open AustrianLawLean.AussStrG.Eheverfahren in
/-- **Frage:** Brauche ich für die einvernehmliche Scheidung einen Anwalt?
    **Antwort:** Vor dem Erstgericht und im Rekurs kannst du selbst auftreten; für den Revisionsrekurs brauchst du einen Rechtsanwalt. Lässt du dich vertreten, dann nur durch einen Rechtsanwalt,
    nicht durch einen Notar oder eine andere Person, und nicht durch denselben Rechtsanwalt wie dein Ehegatte (§ 93 Abs 1 AußStrG). Für eingetragene Partner gilt das sinngemäß
    (§ 43 Abs 1 Z 2 EPG). Bist du nicht anwaltlich vertreten und hast keine Beratung über die gesamten Scheidungsfolgen, weist dich
    das Gericht auf Beratungsangebote hin und gibt Gelegenheit, sie zu nutzen (§ 95 Abs 1). Eltern minderjähriger Kinder müssen sich beraten lassen und das bescheinigen
    (§ 95 Abs 1a). Annahmen: Der Antrag wird heute eingebracht. Praktisch: Lass die
    Vereinbarung zu Unterhalt, Vermögen, Wohnung und Kindern vorher rechtlich prüfen, vor allem wenn ein Ehegatte wirtschaftlich schwächer ist. -/
theorem frage_scheidung_anwalt :
    vertretung93 .scheidungImEinvernehmen .erste .selbst = .besteht ∧ vertretung93 .scheidungImEinvernehmen .rekurs .selbst = .besteht ∧
    vertretung93 .scheidungImEinvernehmen .revisionsrekurs .selbst = .ausgeschlossen ∧ vertretung93 .scheidungImEinvernehmen .erste .rechtsanwalt = .besteht ∧
    vertretung93 .scheidungImEinvernehmen .erste .andererBevollmaechtigter = .ausgeschlossen ∧
    doppelvertretung93 .scheidungImEinvernehmen (some ⟨2026, 12, 1⟩) true = .ausgeschlossen ∧
    hinweisPflicht95 ⟨2026, 12, 1⟩ false false = some .besteht ∧ bescheinigungPflicht95 ⟨2026, 12, 1⟩ true = some .besteht := by
  decide

open AustrianLawLean.AussStrG.Obsorgeverfahren AustrianLawLean.AussStrG.Vertretung in
/-- **Frage:** Brauche ich im Verfahren um Obsorge oder Kontakte einen Anwalt?
    **Antwort:** In erster und zweiter Instanz (Rekurs) darfst du dich selbst vertreten. Für den Revisionsrekurs an den Obersten Gerichtshof brauchst du eine Vertretung (§ 6 Abs 1 und 2 AußStrG). Wenn du dich vertreten lässt, dann nur durch eine Rechtsanwältin oder einen Rechtsanwalt (§ 107 Abs 1 Z 1). Kosten werden in diesen Verfahren nicht ersetzt: Jede Seite zahlt ihre Vertretung selbst, auch wenn sie gewinnt (§ 107 Abs 5). Nicht gemeint ist der Unterhalt: Dort gilt eine eigene Regel (§ 101 AußStrG). Annahme: Der Antrag wurde ab 1. Februar 2013 eingebracht; Stand Dezember 2026. Praktisch: Frag beim Bezirksgericht nach dem Amtstag, lass dich bei einer Familienberatungsstelle beraten und beantrage Verfahrenshilfe, wenn du dir eine Vertretung nicht leisten kannst (§ 7 AußStrG).
-/
theorem frage_obsorge_anwalt :
    selbstHandeln .erste = .besteht ∧ selbstHandeln .rekurs = .besteht ∧ vertretungspflicht6 .revisionsrekurs false = .besteht ∧
    vertretungspflicht6 .rekurs false = .nichtGeregelt ∧
    nurRechtsanwalt107 ⟨2026, 1, 1⟩ .obsorge = some .besteht ∧ nurRechtsanwalt107 ⟨2026, 1, 1⟩ .persoenlicheKontakte = some .besteht ∧
    kostenersatz107 ⟨2026, 1, 1⟩ .obsorge = some .ausgeschlossen := by
  decide

open AustrianLawLean.AussStrG.Obsorgeverfahren in
/-- **Frage:** Mein Kind ist 14 und will den anderen Elternteil nicht mehr sehen. Muss es?
    **Antwort:** Lehnt ein Kind ab dem 14. und vor dem 18. Geburtstag die Kontakte ausdrücklich ab und bleiben eine Belehrung über die Rechtslage (auch darüber, dass Kontakt zu beiden Eltern dem Kind grundsätzlich guttut) und ein Versuch, sich gütlich zu einigen, erfolglos, so weist das Gericht den Antrag auf Regelung der Kontakte ohne weitere Prüfung ab und setzt eine laufende Durchsetzung nicht fort (§ 108 AußStrG; OGH RS0124677). Vor dem 14. Geburtstag gilt das nicht: Dann entscheidet das Gericht nach dem Wohl des Kindes und hört das Kind grundsätzlich an. Die Regel betrifft nur die Kontakte, nicht die Obsorge. Praktisch: Rede in Ruhe mit dem Kind und hör ihm zu, ohne es zu drängen oder gegen den anderen Elternteil einzunehmen; Familien- und Erziehungsberatung kann euch helfen. Stand Dezember 2026; wie der Einzelfall ausgeht, sagt dir nur das Gericht.
-/
theorem frage_kind_14_kontakt :
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ ⟨true, true, true⟩ = some ⟨.besteht, .besteht⟩ ∧
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2012, 3, 2⟩ ⟨true, true, true⟩ = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ ⟨true, true, false⟩ = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2008, 3, 1⟩ ⟨true, true, true⟩ = some ⟨.nichtGeregelt, .nichtGeregelt⟩ := by
  decide

open AustrianLawLean.AussStrG.VorlaeufigeMassnahmenKjht AustrianLawLean.Grundlagen.Fristende AustrianLawLean.AVG.Fristen in
/-- **Frage:** Die Kinder- und Jugendhilfe hat mir mein Kind abgenommen. Bis wann kann ich das Gericht anrufen?
    **Antwort:** Das ist eine sehr belastende Lage, und Fristen laufen schnell. Hat der Träger beim Gericht die Obsorge beantragt, so kannst du (als Person, in deren Obsorge eingegriffen wurde) oder kann das Kind binnen vier Wochen ab Beginn der Maßnahme beantragen, dass das Gericht sie für unzulässig oder vorläufig zulässig erklärt (§ 107a Abs 1 AußStrG). Ist die Maßnahme schon beendet, hast du ab dem Ende drei Monate für den Antrag, dass sie unzulässig war (§ 107a Abs 2). Erklärt das Gericht die Maßnahme für unzulässig, ist das sofort verbindlich, außer das Gericht schließt das aus; bekämpft der Träger das mit Rekurs, gelten nur drei Tage. Gegen die vorläufige Zulässigerklärung gibt es kein Rechtsmittel. Beispiel: Beginn am Montag, 2. März 2026, letzter Tag ist Montag, 30. März 2026. Annahme: §§ 23 AußStrG, 126 ZPO für Feiertage und Wochenenden; Kalender 2026/2027; Stand Dezember 2026. Praktisch: Gib den Antrag sofort beim Bezirksgericht ab oder zu Protokoll, lass dich noch heute beraten (Rechtsanwalt, Amtstag, Kinder- und Jugendanwaltschaft) und beantrage Verfahrenshilfe. Schreib auf, wann die Maßnahme begonnen hat.
-/
theorem frage_kindesabnahme_fristen :
    antragsfristEnde107a1 kalender2026 ⟨2026, 3, 2⟩ = (⟨2026, 3, 30⟩ : AustrianLawLean.Grundlagen.Datum).toTag ∧
    antragsrecht107a1 ⟨2026, 3, 2⟩ true .betroffenObsorge = some .besteht ∧
    rechtsmittel107a ⟨2026, 3, 2⟩ .vorlaeufigZulaessig = some .ausgeschlossen ∧
    antragsfristEnde107a2 kalender2026 ⟨2026, 3, 2⟩ = (⟨2026, 6, 2⟩ : AustrianLawLean.Grundlagen.Datum).toTag := by
  decide

open AustrianLawLean.AussStrG.ErwachsenenschutzVerfahrensrechte AustrianLawLean.AussStrG.Rekurs AustrianLawLean.Grundlagen.Fristende AustrianLawLean.AVG.Fristen in
/-- **Frage:** Das Gericht bestellt für mich einen Erwachsenenvertreter, und ich will das nicht. Kann ich mich wehren?
    **Antwort:** Ja, auch wenn du sonst nicht selbst vor Gericht handeln könntest (§ 116a Abs 1 AußStrG). Alle Beschlüsse werden dir zugestellt, der Bestellungsbeschluss persönlich (§ 116a Abs 2). Du kannst Rekurs
    erheben. Es genügt, dass aus deinem Schreiben klar wird, dass du nicht einverstanden bist (§ 116a Abs 4). Die Frist ist vierzehn Tage ab der Zustellung an dich (§ 46 Abs 1). Beispiel: Zustellung am Freitag,
    11. Dezember 2026, letzter Tag ist Montag, 28. Dezember 2026. Bis die Entscheidung rechtskräftig ist, wirkt die Bestellung nicht (§ 125); für einen einstweiligen Vertreter gilt das nicht, er ist sofort wirksam.
    Annahme: Stand Dezember 2026, das Verfahren läuft nach den Regeln seit 1. Juli 2018. Praktisch: Schreib sofort auf, wann du den Beschluss bekommen hast, und gib dein Schreiben beim Bezirksgericht ab; der
    Erwachsenenschutzverein berät dich. -/
theorem frage_erwachsenenvertreter_wehren :
    verfahrenshandlung116a ⟨2026, 12, 1⟩ true false = some .besteht ∧ mindestinhaltGenuegt ⟨2026, 12, 1⟩ true .ja = some .besteht ∧
    rekursfristEnde46 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by
  decide

open AustrianLawLean.AussStrG.Pflegschaftsrechnung AustrianLawLean.AussStrG.PflegschaftsAufsicht AustrianLawLean.AussStrG.ErwachsenenvertretungKontrolle AustrianLawLean.ABGB.ErwachsenenvertreterPflichten
  AustrianLawLean.Grundlagen.Fristende AustrianLawLean.AVG.Fristen in
/-- **Frage:** Ich bin Erwachsenenvertreterin meiner Mutter. Muss ich dem Gericht jedes Jahr eine Abrechnung schicken?
    **Antwort:** Abrechnen musst du überhaupt nur, wenn das Gericht deine Vermögensverwaltung überwacht (§ 134 AußStrG). Bei dir als nächster Angehöriger tut es das, wenn das Vermögen nennenswert ist und dazu eine Liegenschaft gehört oder Vermögen
    oder Jahreseinkünfte wesentlich über 15 000 Euro liegen, außerdem bei unmittelbar drohender Gefahr (§ 133 Abs 2 und 3). Auch dann ist eine laufende Abrechnung nur zu legen, wenn das Gericht sie aus besonderen Gründen verlangt
    (§ 135 Abs 2); die Antrittsrechnung und am Ende die Schlussrechnung musst du legen. Unabhängig davon bewahrst du die Belege auf, wenn das Vermögen nennenswert ist, und meldest dem Gericht, wenn deine Mutter eine Liegenschaft erwirbt
    oder ihr Vermögen 15 000 Euro übersteigt (§ 135 Abs 3). Auch ohne Abrechnung berichtest du jedes Jahr über eure Kontakte, Wohnort, Befinden und Angelegenheiten deiner Mutter (§ 259 Abs 1 ABGB), erstmals binnen vier Wochen nach Beginn deiner Vertretung über ihre Lebenssituation (§ 130 Abs 1 AußStrG);
    verwaltest du Vermögen oder Einkommen, gibst du bei Antritt außerdem das Vermögen im Einzelnen an (§ 259 Abs 2 ABGB). Beispiel: Deine Mutter hat 8 000 Euro Erspartes, 14 000 Euro Jahreseinkünfte und keine Liegenschaft; ohne Gefahr überwacht das Gericht nicht, du musst keine Rechnung legen.
    Annahme: Stand Dezember 2026; zur Abwehr einer Gefährdung kann das Gericht eine besondere Abrechnung verlangen (§ 135 Abs 4). Praktisch: Führe von Anfang an ein einfaches Kassenbuch und hebe Kontoauszüge und Rechnungen in einer Mappe auf;
    frag beim Amtstag, welche Termine für dich gelten. -/
theorem frage_abrechnung_erwachsenenvertreterin :
    let klein : Vermoegen133 := ⟨.ja, false, some 800000, some 1400000, .nein⟩
    let gross : Vermoegen133 := ⟨.ja, true, some 800000, some 1400000, .nein⟩
    ueberwachungPflicht ⟨2026, 12, 1⟩ .naheAngehoerige klein .nein = some .ausgeschlossen ∧
    ueberwachungPflicht ⟨2026, 12, 1⟩ .naheAngehoerige gross .nein = some .besteht ∧
    rechnungPflicht135 ⟨2026, 12, 1⟩ .naechsterAngehoeriger .antrittsrechnung false .ausgeschlossen = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 12, 1⟩ .naechsterAngehoeriger .laufendeRechnung false .besteht = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 12, 1⟩ .naechsterAngehoeriger .antrittsrechnung false .besteht = some .besteht ∧
    rechnungPflicht135 ⟨2026, 12, 1⟩ .naechsterAngehoeriger .schlussrechnung false .besteht = some .besteht ∧
    sammelpflicht135 ⟨2026, 12, 1⟩ .ja false 1500001 = some ⟨.ja, true⟩ ∧
    (pflichten259 .gesetzlich false).bericht = true ∧ (pflichten259 .gesetzlich true).vermoegensangabe = true ∧
    berichtBis ⟨2026, 3, 2⟩ kalender2026 (tagNr 2026 3 2) = some (tagNr 2026 3 30) := by
  decide

open AustrianLawLean.AussStrG.ErwachsenenvertretungAenderung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Endet die gerichtliche Erwachsenenvertretung meines Vaters von selbst?
    **Antwort:** Ja, sie ist befristet. Es gilt der Tag, der im Bestellungsbeschluss steht; eine spätere Verlängerung der gesetzlichen Höchstfrist ändert ihn nicht (OGH 6 Ob 198/25y). Bei Beschlüssen seit 1. Juli 2025 darf das Gericht höchstens fünf Jahre festsetzen, vorher waren es drei (§ 246 Abs 1 Z 6 ABGB). Das Gericht informiert spätestens sechs Monate vor dem Ende
    (§ 128 Abs 4 AußStrG). Wird die Erneuerung vor dem Ende beantragt, bleibt die Vertretung bis zur rechtskräftigen Entscheidung aufrecht. Ohne Erneuerung stellt das Gericht die Beendigung mit Beschluss fest.
    Beispiel: Die Vertretung läuft bis 1. Juli 2030; ein Antrag am 3. Juni 2030 ist rechtzeitig. Annahmen: Stand Dezember 2026; für ältere Vertretungen gelten Übergangsregeln (§ 1503 ABGB). Praktisch:
    Sprich früh mit dem Gericht oder dem Erwachsenenschutzverein, nicht erst kurz vor Ablauf, und lass dir den rechtzeitigen Antrag bestätigen. -/
theorem frage_erwachsenenvertretung_endet :
    informationBis ⟨2026, 12, 1⟩ ⟨2030, 7, 1⟩ = some ⟨2030, 1, 1⟩ ∧
    antragRechtzeitig128 kalender2026 ⟨2030, 6, 3⟩ ⟨2030, 7, 1⟩ = .ja ∧
    erneuerungAnhaengig128 kalender2026 ⟨2030, 6, 3⟩ ⟨2030, 7, 1⟩ false = .ja ∧
    beendigungFeststellen ⟨2026, 12, 1⟩ false = some .besteht := by
  decide +kernel

end AustrianLawLean.Fragen.Ausserstreit
