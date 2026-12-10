import AustrianLawLean.StVO.Unfall
import AustrianLawLean.StGB.Imstichlassen
import AustrianLawLean.StGB.Koerperverletzung
import AustrianLawLean.KFG.Lenkerauskunft

/-!
# Fall 6.19: Unfall mit Fahrerflucht (fiktiver Fall)

**Dieser Fall ist erfunden.** Namen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und kein Urteil dazu. Er zeigt nur, wie die Module
`StVO.Unfall`, `StGB.Imstichlassen`, `StGB.Koerperverletzung` und `KFG.Lenkerauskunft` an einem Sachverhalt zusammenspielen.

## Sachverhalt

Am Samstag, 21. November 2026, biegt Herr Gruber in einer Stadt mit seinem Pkw nach rechts ab und streift dabei eine Radfahrerin, Frau Maier. Sie stürzt, hat
eine Prellung und Abschürfungen (Gesundheitsschädigung, die nicht länger als 14 Tage dauert) und ihr Fahrrad ist beschädigt. Herr Gruber hält kurz an, sieht, dass sie
sich aufrichtet, und fährt weiter, ohne Name und Anschrift anzugeben und ohne die Polizei oder die Rettung zu verständigen; er hätte den Unfall bemerken müssen. Der Passant
Herr Leitner sieht alles, merkt sich das Kennzeichen und kann selbst Erste Hilfe leisten.

**Annahmen des Falls** (sie stehen so in den Beispielen unten): Es liegt ein Verkehrsunfall vor und Herr Gruber ist ursächlich beteiligt. Weitere Schäden sind nicht zu befürchten
(Abs 1 lit b entfällt). Es kommt zu keiner amtlichen Aufnahme, und niemand hat einander Name und Anschrift nachgewiesen. Für § 94 StGB nimmt der Fall an, dass Herr Gruber die
Verletzung zumindest ernstlich für möglich hielt und die Hilfe unterlassen wollte (Vorsatz); für § 4 StVO genügt dagegen, dass er den Unfall hätte erkennen müssen. Das Verschulden
bei der Körperverletzung ist leichte Fahrlässigkeit. Herr Leitner ist durch nichts gefährdet, andere wichtige Interessen und sonstige Gründe stehen der Hilfe nicht entgegen. Am Dienstag, 1. Dezember 2026, wird Herrn Gruber als Zulassungsbesitzer
eine schriftliche Lenkeranfrage zugestellt; er gibt am Freitag, 4. Dezember, einen Brief zur Post, in dem er sich selbst als Lenker mit Name und Anschrift nennt
(er langt am Montag, 7. Dezember, ein).

Welche Pflichten hatte Herr Gruber, und hat er sie verletzt? Was musste Herr Leitner tun? Ist Herr Gruber nach § 94 StGB strafbar, und wie hängt das mit der
Körperverletzung zusammen? War seine Lenkerauskunft rechtzeitig? Was gilt bei bloßem Sachschaden, und was, wenn er sich am Abend bei der Polizei meldet?

## Was der Fall zeigt

* **Die Pflichten nach § 4 StVO (`gruber_pflichten`):** Bei Personenschaden trifft Herrn Gruber die Pflicht anzuhalten, Hilfe zu leisten und die Polizei
  sofort zu verständigen; die Mitwirkung ist bei Personenschaden Pflicht. Die Verständigung nach Abs 5 gilt nur bei Sachschaden, nicht daneben (`gruber_pflichten`).
  Die Übertretung (Tatbestand) steht fest, wenn er nicht verständigt hat und vom Unfall wusste oder wissen musste; ohne dieses Wissen liegt sie nicht vor (`gruber_tatbestand`).
  Ob das kurze Anhalten der Anhaltepflicht genügt, entscheidet das Modell nicht: Es fragt nur, ob die Pflicht besteht, nicht, ob er ihr nachgekommen ist. Zur Mitwirkung am Unfallort
  verlangt die Rechtsprechung das Abwarten der Organe, aber nicht ein ununterbrochenes „Verharren“ (VwGH Ra 2015/02/0177, siehe `StVO/Unfall`).
* **Der Passant (`leitner_zeuge`):** Als Zeuge muss Herr Leitner zumutbare Hilfe leisten; er muss dafür sorgen, dass Hilfe herbeigeholt werden kann; kümmern sich schon
  andere um die Verletzte, entfällt die Pflicht (§ 4 Abs 3 und 4 StVO). Die Zumutbarkeit ist hier bejaht, weil weder eigene Gefährdung noch verletzte wichtige Interessen noch ein
  sonstiger Grund (die Aufzählung ist nur „insbesondere“) entgegensteht.
* **Imstichlassen (`gruber_imstichlassen`):** Wer einem anderen, dessen Verletzung am Körper er verursacht hat, die erforderliche Hilfe vorsätzlich nicht leistet, ist nach § 94
  StGB strafbar; ob die Hilfe „erforderlich“ war, ist eine Wertung (bei einer Bagatellverletzung wie einer Prellung kann die Hilfsbedürftigkeit fehlen, OGH RS0093466; hier offen), nicht
  Wortlaut. Ist die Hilfe erforderlich und handelte er vorsätzlich (Annahme des Falls), liegt Strafbarkeit mit einem Strafrahmen von bis zu 12 Monaten Freiheitsstrafe oder 720 Tagessätzen
  vor; ist die Erforderlichkeit oder der Vorsatz offen, bleibt das Ergebnis offen, und ohne Vorsatz liegt kein Tatbestand vor (OGH RS0093408, RS0093422: Fahrlässigkeit genügt nicht).
* **Die Körperverletzung (`kv_und_abs4`):** Nach Abs 4 ist § 94 nicht anzuwenden, wenn der Täter schon wegen der Verletzung mit der gleichen oder einer strengeren Strafe bedroht ist.
  Fahrlässige Körperverletzung bei leichter Fahrlässigkeit, einer Verletzung von nicht mehr als 14 Tagen Dauer ohne Dauerfolge, die nicht an sich schwer ist, ist nach § 88 Abs 2 Z 2 nicht zu
  bestrafen (Modell: straflos), bei längerer Dauer bis 3 Monate; beides ist weniger als die 12 Monate nach § 94: Die Subsidiarität greift nicht (Lesart: Vergleich der Höchstmaße).
* **Die Lenkerauskunft (`gruber_lenkerauskunft`):** Die Frist endet zwei Wochen nach Zustellung am 15. Dezember 2026; maßgebend ist die Postaufgabe am 4. Dezember: rechtzeitig und
  mit genügendem Inhalt, also erfüllt. Gibt er keine Auskunft oder erst nach der Frist zur Post, ist der Tatbestand erfüllt. Das sagt nichts darüber, ob er die Pflichten nach § 4 StVO verletzt hat; die
  Auskunft ist hier der Beweis, dass er der Lenker war (die Behörde würdigt frei).
* **Variante: nur Sachschaden (`variante_sachschaden`):** Hätte Herr Gruber nur ein geparktes Fahrrad beschädigt und niemand wäre angetroffen worden, müsste er anhalten und die Polizei ohne
  unnötigen Aufschub verständigen (Abs 5) und hätte keine Hilfepflicht.
* **Variante: Meldung am Abend (`variante_meldung`):** Meldet er sich am Abend selbst bei der Polizei, ist die Verständigung (nach Abs 2) erfolgt; ob sie „sofort“ war, ist eine Wertung
  (VwGH: strenge Auslegung), das Modell lässt es offen und erfindet keine Frist in Stunden (`variante_meldung`). Die Anhaltepflicht und die Mitwirkung bleiben davon unberührt.

## Verwendete Normen

RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: StVO § 4 (`NOR40214078`, siehe `StVO/Unfall`); StGB § 94
(`NOR40173622`, siehe `StGB/Imstichlassen`) und §§ 83 bis 88 (siehe `StGB/Koerperverletzung`); KFG § 103 (`NOR40253991`, siehe `KFG/Lenkerauskunft`).

## Nicht modelliert

* Die Strafen für die Übertretung des § 4 StVO (§ 99 StVO, zweiter Lauf von AP 178), die Entziehung der Lenkberechtigung nach § 7 Abs 3 Z 5 FSG
  (die Fahrerflucht nach einem Unfall mit Verletzung ist dort eine bestimmte Tatsache; hier nicht modelliert), die zivilrechtliche Haftung (EKHG, ABGB),
  Konkurrenzen und das Doppelbestrafungsverbot zwischen § 4 StVO und § 94 StGB, Verschulden und Beweis.
* Ob das kurze Anhalten der Anhaltepflicht genügte und wie lange er am Unfallort bleiben musste, ob die Hilfe erforderlich war (Wertung), ob Vorsatz vorlag (Annahme des Falls), und die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Unfallflucht

open AustrianLawLean.StVO.Unfall AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen

/-- Herr Gruber: Er lenkt, es gibt einen Personen- und Sachschaden, niemand hat Name und Anschrift nachgewiesen, weitere Schäden sind nicht zu befürchten, es kam zu
    keiner amtlichen Aufnahme. Dass ein Verkehrsunfall vorliegt und er ursächlich beteiligt ist, steht fest. -/
def gruber : Sachverhalt :=
  { verkehrsunfall := .ja, ursaechlich := .ja, weitereSchaeden := .nein, lenker := true, schaden := .person, nachweis := .keiner,
    amtlicheAufnahme := false }

/-- Teil 1: Die Pflichten. Anhalten, Hilfe, Mitwirkung und sofortige Verständigung der Polizei; Maßnahmen nach Abs 1 lit b entfallen (kein weiterer Schaden zu befürchten);
    die Verständigung nach Abs 5 gilt nicht. Die Übertretung: nicht verständigt und Kenntnis (Wissen oder Wissenmüssen): Tatbestand; ohne Kenntnis nicht; Kenntnis offen: offen. -/
theorem gruber_pflichten :
    pflichten gruber =
      { anhalten := ja, massnahmen := nein, mitwirken := ja, hilfe := ja, polizeiSofort := ja, polizeiOhneAufschub := nein } := by
  decide

/-- Die Übertretung der Verständigungspflicht (Abs 2): Tatbestand mit Kenntnis (Wissen oder Wissenmüssen), kein Tatbestand ohne Kenntnis, offen bei offener Kenntnis. -/
theorem gruber_tatbestand :
    uebertretungsTatbestand (pflichten gruber).polizeiSofort (verstaendigungErfuellt false offen) ja = ja ∧
    uebertretungsTatbestand (pflichten gruber).polizeiSofort (verstaendigungErfuellt false offen) nein = nein ∧
    uebertretungsTatbestand (pflichten gruber).polizeiSofort (verstaendigungErfuellt false offen) offen = offen := by
  decide

/-- Teil 2: Herr Leitner, der Zeuge. Er kann helfen und die Hilfe ist zumutbar (keine eigene Gefährdung, keine verletzten anderen Interessen): Er muss helfen und die
    Herbeiholung von Hilfe ermöglichen. Sorgt schon jemand für die Hilfe, trifft ihn die Pflicht nicht. -/
theorem leitner_zeuge :
    zeuge .zeuge true false false true (zumutbar nein nein nein) = .zumutbareHilfeLeisten ∧
    ermoeglichen (zeuge .zeuge true false false true (zumutbar nein nein nein)) = ja ∧
    zeuge .zeuge true false true true (zumutbar nein nein nein) = .andereSorgenFuerHilfe ∧
    ermoeglichen (zeuge .zeuge true false true true (zumutbar nein nein nein)) = nein := by
  decide

/-- Teil 3: § 94 StGB. Verursacht, nicht geholfen, Hilfe erforderlich und Vorsatz (Annahmen des Falls): strafbar, Strafrahmen 12 Monate oder 720 Tagessätze. Ist die Erforderlichkeit oder der
    Vorsatz offen, bleibt das Ergebnis offen; ohne Vorsatz kein Tatbestand; ist die Hilfe nicht zuzumuten (Gefahr für den Täter), entschuldigt. -/
def imstich : StGB.Imstichlassen.Sachverhalt :=
  { verursacht := .ja, hilfeErforderlich := .ja, hilfeGeleistet := false, vorsatz := .ja, zumutbar := .ja, strengerBedroht := .nein,
    folge := .keine }

theorem gruber_imstichlassen :
    StGB.Imstichlassen.beurteile imstich = .strafbar 12 (some 720) ∧
    StGB.Imstichlassen.beurteile { imstich with hilfeErforderlich := .offen } = .offen ∧
    StGB.Imstichlassen.beurteile { imstich with vorsatz := .offen } = .offen ∧
    StGB.Imstichlassen.beurteile { imstich with vorsatz := .nein } = .keinTatbestand ∧
    StGB.Imstichlassen.beurteile { imstich with zumutbar := .nein } = .entschuldigt := by
  decide

/-- Teil 4: Die Subsidiarität nach Abs 4. Der Höchstwert der Strafdrohung wegen der Verletzung: leichte Fahrlässigkeit und 10 Tage: nicht zu bestrafen (0); 20 Tage: § 88 Abs 1 bis 3 Monate;
    beides unter den 12 Monaten des § 94 Abs 1, die Voraussetzung des Abs 4 liegt nicht vor. -/
theorem kv_und_abs4 :
    (StGB.Koerperverletzung.beurteile .ab2020 (StGB.Koerperverletzung.einfach .leichteFahrlaessigkeit 10)).hoechst = 0 ∧
    (StGB.Koerperverletzung.beurteile .ab2020 (StGB.Koerperverletzung.einfach .leichteFahrlaessigkeit 20)).hoechst = 3 ∧
    (StGB.Koerperverletzung.beurteile .ab2020 (StGB.Koerperverletzung.einfach .leichteFahrlaessigkeit 10)).hoechst
      < (StGB.Imstichlassen.rahmen .keine).1 ∧
    (StGB.Koerperverletzung.beurteile .ab2020 (StGB.Koerperverletzung.einfach .leichteFahrlaessigkeit 20)).hoechst
      < (StGB.Imstichlassen.rahmen .keine).1 := by
  decide

/-- Teil 5: Die Lenkerauskunft: Zugestellt am 1. Dezember 2026, Fristende 15. Dezember; zur Post am 4. Dezember: rechtzeitig und genügend: erfüllt. Ohne Antwort: nicht erteilt (Tatbestand
    erfüllt); zur Post erst am 16. Dezember: zu spät. -/
def anfrage : KFG.Lenkerauskunft.Anfrage := { schriftlich := true, zugestellt := tagNr 2026 12 1 }

theorem gruber_lenkerauskunft :
    KFG.Lenkerauskunft.fristEnde kalender2026 anfrage = some (tagNr 2026 12 15) ∧
    KFG.Lenkerauskunft.beurteile kalender2026 anfrage
      (some { einlangen := tagNr 2026 12 7, postaufgabe := some (tagNr 2026 12 4), inhalt := .lenkerBenannt true true }) false false = .erfuellt ∧
    KFG.Lenkerauskunft.beurteile kalender2026 anfrage none false false = .nichtErteilt ∧
    KFG.Lenkerauskunft.tatbestandErfuellt (KFG.Lenkerauskunft.beurteile kalender2026 anfrage none false false) = true ∧
    KFG.Lenkerauskunft.beurteile kalender2026 anfrage
      (some { einlangen := tagNr 2026 12 18, postaufgabe := some (tagNr 2026 12 16), inhalt := .lenkerBenannt true true }) false false = .zuSpaet := by
  decide

/-- Variante: nur Sachschaden an einem geparkten Fahrrad, niemand angetroffen: Anhalten und Verständigung der Polizei ohne unnötigen Aufschub (Abs 5), keine Hilfepflicht. -/
theorem variante_sachschaden :
    let s : Sachverhalt := { gruber with schaden := .fremderSach }
    (pflichten s).anhalten = ja ∧ (pflichten s).polizeiOhneAufschub = ja ∧ (pflichten s).hilfe = nein ∧ (pflichten s).polizeiSofort = nein := by
  decide

/-- Variante: Er meldet sich am Abend bei der Polizei. Die Verständigung ist erfolgt, ob sie sofort war, ist eine Wertung; das Modell lässt den Tatbestand offen (nicht erfüllt und
    nicht erfüllt festgestellt). -/
theorem variante_meldung :
    uebertretungsTatbestand (pflichten gruber).polizeiSofort (verstaendigungErfuellt true offen) ja = offen ∧
    uebertretungsTatbestand (pflichten gruber).polizeiSofort (verstaendigungErfuellt true ja) ja = nein ∧
    uebertretungsTatbestand (pflichten gruber).polizeiSofort (verstaendigungErfuellt true nein) ja = ja := by
  decide

end AustrianLawLean.Faelle.Unfallflucht
