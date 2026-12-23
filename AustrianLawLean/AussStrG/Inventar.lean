import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Todesfallverfahren

/-!
# Inventar und Vermögenserklärung (§§ 165 bis 170 AußStrG)

Wann ein Verzeichnis der Verlassenschaft zu errichten ist, was hineingehört, wie bewertet wird und was an seine Stelle tritt. Die Anlässe des § 165 standen bisher in
`AussStrG.Verlassenschaftsverfahren`. Der Gesamtausgang rechnet die Einantwortung in `AussStrG.Einantwortung`; ob ein Inventar nötig ist, ist dort die Eingabe
`inventarErforderlich`, die `inventarErforderlich` aus diesem Modul liefern kann.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 165 (`NOR40173168`), § 166 (`NOR40173159`), § 167 (`NOR40204948`), § 168 (`NOR40173160`), § 169 (`NOR40046797`), § 170 (`NOR40046798`).

Vorfassungen, mit denen verglichen wurde: § 165 (`NOR40046793`), § 165 (`NOR40173158`), § 166 (`NOR40046794`), § 167 (`NOR40046795`), § 168 (`NOR40046796`).

Gilt ab: §§ 165 bis 170 für Verfahren, die erstmals nach dem 31. Dezember 2004 anhängig wurden (§ 205, `AussStrG.Geltung.anwendbar205`). Neu durch das ErbRÄG 2015 und datiert: § 165 Abs 1 Z 7 (Todesfälle ab 17. August 2015, § 207k Abs 3) und § 168 Abs 1 Satz 2 (Verfahren, die nach dem 31. Dezember 2016 anhängig werden, § 207k Abs 2). Die übrigen Änderungen sind Wortwahl (Noterben zu Pflichtteilsberechtigten, Einberufung zu Aufforderung, Nachlasszugehörigkeit zu Zugehörigkeit zur Verlassenschaft, Pflegebefohlene zu schutzberechtigten Personen) und werden gleich gerechnet.

Zitate:
* **§ 165 AußStrG:**
  * § 165 Abs 1 Satz 1: „Ein Inventar ist zu errichten,“
  * § 165 Abs 1 Z 1: „wenn eine bedingte Erbantrittserklärung abgegeben wurde;“
  * § 165 Abs 1 Z 2: „wenn Personen, die als Pflichtteilsberechtigte in Frage kommen, minderjährig sind oder aus anderen Gründen einen gesetzlichen Vertreter benötigen;“
  * § 165 Abs 1 Z 3: „wenn die Absonderung der Verlassenschaft (§ 812 ABGB) bewilligt wurde;“
  * § 165 Abs 1 Z 4: „soweit auf eine Nacherbschaft Bedacht zu nehmen ist oder letztwillig eine Privatstiftung errichtet wurde;“
  * § 165 Abs 1 Z 5: „wenn die Verlassenschaft dem Staat als erblos zufallen könnte (§ 184);“
  * § 165 Abs 1 Z 6: „soweit eine dazu berechtigte Person oder der Verlassenschaftskurator dies beantragt;“
  * § 165 Abs 1 Z 7: „wenn das Erbstatut die Haftung des Erben auf den Wert der Verlassenschaft beschränkt oder der Erbe durch Erklärung die Haftung darauf beschränkt.“
  * § 165 Abs 2: „In den Fällen des Abs. 1 Z 1 sind von Amts wegen die Verlassenschaftsgläubiger aufzufordern (§ 174).“
* **§ 166 AußStrG:**
  * § 166 Abs 1: „Das Inventar dient als vollständiges Verzeichnis der Verlassenschaft (§ 531 ABGB), nämlich aller körperlichen Sachen und aller vererblichen Rechte und Verbindlichkeiten des Verstorbenen und ihres Wertes im Zeitpunkt seines Todes.“
  * § 166 Abs 2 Satz 1: „Wird die Behauptung bestritten, dass eine Sache zum Verlassenschaftsvermögen zählt, so hat das Gericht darüber zu entscheiden, ob diese Sache in das Inventar aufgenommen beziehungsweise ausgeschieden wird.“
  * § 166 Abs 2 Satz 2: „Befand sich die Sache zuletzt im Besitz des Verstorbenen, so ist sie nur dann auszuscheiden, wenn durch unbedenkliche Urkunden bewiesen wird, dass sie nicht zum Verlassenschaftsvermögen zählt.“
  * § 166 Abs 3: „Zur Feststellung der Zugehörigkeit zur Verlassenschaft sind Dritte verpflichtet, Zutritt zu den strittigen Gegenständen zu gewähren und deren Besichtigung und Beschreibung zu gestatten.“
* **§ 167 AußStrG:**
  * § 167 Abs 1 Satz 1: „Bewegliche Sachen sind mit dem Verkehrswert zu bewerten.“
  * § 167 Abs 1 Satz 2: „Der Bewertung von Hausrat, Gebrauchsgegenständen und anderen beweglichen Sachen offensichtlich geringen Wertes können die unbestrittenen und unbedenklichen Angaben aller Parteien zugrunde gelegt werden, wenn nicht der Gerichtskommissär oder das Gericht Bedenken gegen diese Bewertung hat oder das Interesse einer schutzberechtigten Person oder andere besondere Umstände die Beiziehung eines Sachverständigen erfordern.“
  * § 167 Abs 2: „Unbewegliche Sachen sind grundsätzlich mit ihrem dreifachen Einheitswert, beantragt dies aber eine Partei oder ist es im Interesse einer schutzberechtigten Person erforderlich, nach dem Liegenschaftsbewertungsgesetz zu bewerten.“
  * § 167 Abs 3: „Schulden sind mit ihren ziffernmäßigen Rückständen samt Nebengebühren zum Todestag anzuführen, sofern dies ohne weitläufige Erhebungen und großen Zeitverlust möglich ist.“
* **§ 168 AußStrG:**
  * § 168 Abs 1 Satz 1: „Bei der Errichtung des Inventars hat der Gerichtskommissär die gleichen Befugnisse wie bei der Todesfallaufnahme (§ 146 Abs. 1).“
  * § 168 Abs 1 Satz 2: „Den Pflichtteilsberechtigten steht es frei, der Schätzung beizuwohnen und sich dazu zu äußern.“
  * § 168 Abs 2 Satz 1: „Zum Zweck der Errichtung eines Inventars kann der Gerichtskommissär Sachverständige auch außerhalb des Sprengels des Verlassenschaftsgerichts beiziehen und die Parteien zur direkten Zahlung der Gebühren auffordern.“
  * § 168 Abs 2 Satz 2: „Werden die Gebühren direkt entrichtet, so unterbleibt ein Beschluss über die Bestimmung der Gebühren.“
  * § 168 Abs 3: „Die Kosten der Errichtung eines Inventars trägt die Verlassenschaft.“
* **§ 169 AußStrG:**
  * § 169 Satz 1: „Das Inventar ist den Parteien ohne Zustellnachweis zu übermitteln.“
  * § 169 Satz 2: „Einer Annahme zu Gericht bedarf es nicht.“
* **§ 170 AußStrG:**
  * § 170 Satz 1: „Ist kein Inventar zu errichten, so hat der Erbe das Verlassenschaftsvermögen nach allen Bestandteilen wie in einem Inventar zu beschreiben und zu bewerten und die Richtigkeit und Vollständigkeit der Erklärung durch seine oder seines Vertreters Unterschrift zu bekräftigen.“
  * § 170 Satz 2: „Der Erklärende ist auf die strafrechtlichen Folgen einer wahrheitswidrigen Erklärung hinzuweisen.“
  * § 170 Satz 3: „Die Vermögenserklärung tritt in der Abhandlung an die Stelle des Inventars.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, bis zu 50 Treffer je Paragraf (§ 165: 28, § 166: 38, § 167: 16, § 168: 3, § 169: 4, § 170: 23 Treffer). VfGH zu §§ 165 bis 167: keine Treffer. VwGH nicht abgefragt. Neuere Rechtssätze sind gelesen, die Treffer vor 2004 (AußStrG 1854) nur gesichtet.

* § 165, OGH **RS0135476** (`ECLI:AT:OGH0002:2025:RS0135476`, 2Ob103/25y; 2025-06-26): »Auch der Pflichtteilsberechtigte, der gleichzeitig als gesetzlicher Miterbe in Betracht kommt, aber (noch) keine bedingte Erbantrittserklärung abgegeben hat, ist zur Antragstellung nach § 165 Abs 1 Z 6 AußStrG legitimiert.« Einordnung: im Modell: Pflichtteilsberechtigte sind zum Antrag nach Z 6 berechtigt, auch wenn sie als Miterben in Betracht kommen und noch keine Erklärung abgegeben haben (`Antragsteller165.pflichtteilsberechtigter`).
* § 165, OGH **RS0121988** (`ECLI:AT:OGH0002:2007:RS0121988`, 7Ob292/06a; 6Ob287/08m; 5Ob30/10p; 4Ob112/12t; 9Ob54/12z; 2Ob205/14g; 2Ob55/15z; 2Ob183/15y; 2Ob83/18x; 2Ob108/18y; 2Ob107/18a; 2Ob102/19t; 2Ob84/21y; 2Ob84/23a; 2Ob189/23t; 2023-10-25): »Der Antrag der Pflichtteilsberechtigten, Konten des Erblassers, die dem Verlassenschaftsgericht bereits bekannt sind, rückwirkend vom Todestag zu öffnen, ist zulässig. Der Antrag dient der Erforschung, ob weitere Vermögenswerte im Besitz des Erblassers zum Todeszeitpunkt stehen, und zwar mit den Mitteln, die dem Erblasser und damit der Verlassenschaft zustehen. Das in § 38 BWG verankerte Bankgeheimnis steht dem nicht entgegen.« Einordnung: Antrag auf Öffnung von Konten ab dem Todestag; nicht modelliert.
* § 165, OGH **RS0126101** (`ECLI:AT:OGH0002:2010:RS0126101`, 2Ob229/09d; 5Ob165/13w; 6Ob214/13h; 2016-11-16), Wortlaut nicht zitiert. Einordnung: der Beschluss über den Antrag auf ein Inventar ist selbständig anfechtbar; nicht modelliert.
* § 165, OGH **RS0132172** (`ECLI:AT:OGH0002:2018:RS0132172`, 2Ob64/18b (2Ob65/18z); 2Ob206/18k; 2Ob99/19a; 2Ob53/19m; 2Ob200/20f; 2Ob19/20p; 2Ob84/21y; 2Ob74/21b; 2Ob33/22z; 2Ob86/22v; 2Ob84/23a; 2Ob129/23v; 2Ob189/23t; 2Ob217/23k; 2Ob42/25b; 2Ob70/26x; 2026-05-19): »Beschlüsse, die im Verfahren zur Errichtung des Inventars gefasst werden, haben grundsätzlich verfahrensleitenden Charakter und sind daher nicht selbständig anfechtbar. Ihre Richtigkeit kann in gewissen Fällen mittelbar dadurch überprüft werden, dass eine Partei nach Errichtung des Inventars einen Antrag nach § 166 Abs 2 AußStrG oder einen auf formale Mängel des Inventars (Substanzlosigkeit, fehlende Nachvollziehbarkeit, Missachtung der Rahmenbedingungen für die Bewertung) gestützten Antrag nach § 7a GKG stellt. Über solche Anträge ergehende Beschlüsse sind nach den allgemeinen Grundsätzen anfechtbar.« Einordnung: verfahrensleitende Beschlüsse zum Inventar sind nicht selbständig anfechtbar; nicht modelliert.
* § 165, OGH **RS0007756** (`ECLI:AT:OGH0002:1969:RS0007756`, 6Ob95/69; 1Ob29/91; 2Ob183/15y; 2016-09-29): »Ist wegen bedingter Erbserklärung ohnehin ein Inventar zu errichten, so wäre es ein überflüssiger Formalismus, vom Noterben noch einen besonderen Antrag auf Inventarserrichtung zu fordern, damit er Beteiligtenstellung erlange.« Einordnung: altes Recht (AußStrG 1854); nicht übertragen.
* § 166, OGH **RS0122722** (`ECLI:AT:OGH0002:2007:RS0122722`, 2Ob153/07z; 10Ob58/08i; 5Ob140/10i; 3Ob207/11d; 2Ob189/11z; 2Ob154/11b; 2Ob85/24z; 2024-06-25): »Maßgeblich für die Aufnahme in das Inventar sind in erster Linie die Besitzverhältnisse am Todestag des Erblassers.« Einordnung: maßgeblich sind die Besitzverhältnisse am Todestag; im Modell die Eingabe zum letzten Besitz des Verstorbenen (`ausscheiden166`).
* § 166, OGH **RS0121985** (`ECLI:AT:OGH0002:2007:RS0121985`, 7Ob17/07m; 7Ob234/07y; 6Ob287/08m; 1Ob75/09z; 6Ob213/09f; 3Ob124/10x; 5Ob140/10i; 2Ob189/11z; 5Ob36/12y; 6Ob5/13y; 2Ob176/12i; 7Ob156/13m; 4Ob143/13b; 1Ob108/13h; 2Ob178/13k; 2Ob195/13k; 4Ob166/14m; 2Ob55/15z; 2Ob103/15h; 2Ob43/17p; 2Ob60/18i; 2Ob166/21g; 2Ob33/22z; 2Ob85/24z; 2024-06-25): »Gemäß § 166 Abs 2 AußStrG 2005 ist nur darüber zu entscheiden, ob eine Sache in das Inventar aufgenommen oder ausgeschieden wird, nicht jedoch darüber, ob die Sache als Eigentum des Erblassers zum Verlassenschaftsvermögen gehört. Allzu komplizierte Eigentumsfragen sollen die Abhandlung nicht verzögern.« Einordnung: das Gericht entscheidet nur über Aufnahme oder Ausscheiden, nicht über das Eigentum; im Modell trifft `ausscheiden166` keine Aussage über das Eigentum.
* § 166, OGH **RS0006465** (`ECLI:AT:OGH0002:1968:RS0006465`, 6Ob194/68; 6Ob294/70 (6Ob295/70); 6Ob634/76; 6Ob632/79; 3Ob585/84 (3Ob586/84); 8Ob583/87 (8Ob584/87); 6Ob16/89; 1Ob690/89; 6Ob574/90; 1Ob530/95; 6Ob2332/96a (6Ob2333/96y); 10Ob184/97z; 10Ob89/98f; 2Ob26/98g; 8Ob10/99z; 7Ob31/01m; 7Ob71/01v; 1Ob235/01t; 6Ob101/02z; 8Ob159/02v; 6Ob171/02v; 6Ob73/03h; 4Ob170/03h; 7Ob282/03a; 1Ob279/06w; 9Ob14/07k; 5Ob108/07d; 3Ob272/07g; 4Ob134/08x; 7Ob220/08s; 4Ob104/09m; 6Ob213/09f; 8Ob41/10b; 2Ob226/09p (2Ob227/09k; 2Ob228/09g); 1Ob190/10p; 8Ob16/12d; 9Ob20/12z; 1Ob67/12b; 2Ob176/12i; 4Ob3/13i; 5Ob165/13w; 1Ob108/13h; 7Ob158/13f; 4Ob166/14m; 6Ob197/14k; 5Ob40/15s; 2Ob55/15z; 2Ob23/16w; 2Ob150/16x; 2Ob226/19b; 2Ob33/22z; 2Ob59/23z; 2Ob189/23t; 2023-10-25): »Die Inventierung wird nur für die Zwecke des Nachlassverfahrens vorgenommen, und die bezügliche Entscheidung des Abhandlungsgerichtes hat Wirkungen auch nur für dieses Verfahren, nicht aber darüber hinaus. Den Parteien bleibt es vielmehr, und zwar ohne dass es dazu einer Verweisung auf den Rechtsweg bedürfte (NZ 1928,60), unbenommen, die Frage im Rechtsweg endgültig auszutragen.« Einordnung: Wirkung des Inventars nur im Verlassenschaftsverfahren, die Zugehörigkeit bleibt im Rechtsweg austragbar; keine Funktion, nur hier festgehalten.
* § 166, OGH **RS0131966** (`ECLI:AT:OGH0002:2018:RS0131966`, 2Ob12/18f; 2Ob53/19m; 2Ob33/22z; 2Ob3/25t; 2025-03-25): »Guthaben auf Oder-Konten sind mangels Bescheinigung des Gegenteils nur mit dem anteilig auf den Erblasser entfallenden Teil als Aktiva der Verlassenschaft anzusehen (so schon 1 Ob 108/13h).« Einordnung: Oder-Konto: im Zweifel nur der anteilige Teil (`oderKontoAktiva`).
* § 166, OGH **RS0131962** (`ECLI:AT:OGH0002:2018:RS0131962`, 2Ob64/17a; 2Ob4/18d; 2Ob101/20x; 2021-06-25): »Die Identifizierung des Verstorbenen beim Bankinstitut ist ein ebenso starkes Indiz für seine Berechtigung in Bezug auf eine Spareinlage wie in sonstigen Fällen sein Besitz. Auf den Besitz (der Sparurkunde) kommt es in diesem Fall nicht an.« Einordnung: Identifizierung beim Bankinstitut als Indiz; Frage der Beweiswürdigung, nicht modelliert.
* § 167, OGH **RS0127915** (`ECLI:AT:OGH0002:2012:RS0127915`, 2Ob189/11z; 2012-06-13): »Im Abhandlungsverfahren erfolgt die Schätzung des Nachlassvermögens (nur) im Zuge der Errichtung eines Inventars. Gegenstand der Bewertung nach § 167 Abs 1 und 2 AußStrG sind daher nur solche bewegliche und unbewegliche Sachen, die in das Inventar aufzunehmen sind.« Einordnung: bewertet wird nur, was in das Inventar gehört; im Modell verlangt `massstab167` die Aufnahme nicht eigens (Annahme).
* § 167, OGH **RS0007898** (`ECLI:AT:OGH0002:1949:RS0007898`, 3Ob53/49; 2Ob1165/22; 1R181/20; 2020-06-29): »Bei der auf Antrag eines Pflichtteilsberechtigten vorgenommenen Inventierung und Schätzung ist der Wert des Nachlassvermögens am Todestag des Erblassers einzusetzen.« Einordnung: Wert am Todestag, ergangen zum Pflichtteil (AußStrG 1854); § 166 Abs 1 sagt das jetzt selbst.
* § 167, OGH **RS0130694** (`ECLI:AT:OGH0002:2016:RS0130694`, 2Ob55/15z; 2Ob23/16w; 2Ob183/15y; 2016-11-16), Wortlaut nicht zitiert. Einordnung: die Bewertungsmethode bei einem GmbH-Anteil ist dem streitigen Verfahren vorbehalten; nicht modelliert.
* § 165, OGH **RS0122012** (`ECLI:AT:OGH0002:2007:RS0122012`, 9Ob14/07k; 2007-03-28): »Weist das Forderungsschreiben eines Verlassenschaftsgläubigers die in § 167 Abs 3 AußStrG genannten Mindesterfordernisse auf, sodass das Verlassenschaftsgericht Rechtsgrund, Höhe und Fälligkeit der Forderung unschwer feststellen kann, ist sie - nur für das Verlassenschaftsverfahren bindend - als Passivum in das Inventar aufzunehmen.« Einordnung: zu § 167 Abs 3: ein Forderungsschreiben mit den Mindestangaben wird als Passivum aufgenommen; nicht modelliert.
* § 168, OGH **RS0130695** (`ECLI:AT:OGH0002:2016:RS0130695`, 2Ob55/15z; 2Ob23/16w; 2Ob183/15y; 2016-09-29), Wortlaut nicht zitiert. Einordnung: Sachverständige bestellt der Gerichtskommissär ohne Gerichtsbeschluss; im Modell `beiziehung168`.
* § 169, OGH **RS0135438** (`ECLI:AT:OGH0002:2025:RS0135438`, 2Ob42/25b; 2025-04-29): »Das Unterbleiben der Zustellung des Inventars hindert die Einantwortung.« Einordnung: ohne Zustellung des Inventars keine Einantwortung; im Modell in `AussStrG.Einantwortung.einantwortung177`.
* § 170, OGH **RS0127769** (`ECLI:AT:OGH0002:2012:RS0127769`, 8Ob3/12t; 2Ob52/19i; 2019-07-25): »Für eine Entscheidung des Verlassenschaftsgerichts darüber, welche Gegenstände in die Vermögenserklärungen aufgenommen oder daraus ausgeschieden werden sollen, besteht keine gesetzliche Grundlage.« Einordnung: über den Inhalt der Vermögenserklärung entscheidet das Verlassenschaftsgericht nicht; nicht modelliert.

VfGH 7. Oktober 2014, G 27/2014 ua (`ECLI:AT:VFGH:2014:G27.2014`): Der Antrag, § 167 Abs 2 aufzuheben, wurde abgewiesen; das Anknüpfen der Gerichtskommissionsgebühr an die Bewertung mit dem dreifachen Einheitswert ist nicht gleichheitswidrig. § 167 Abs 2 gilt daher unverändert.

## Befunde

* **„wenn“ und „soweit“ (`ausstr_inventar_umfang`):** Die Z 1, 2, 3, 5 und 7 verlangen ein Inventar der ganzen Verlassenschaft, die Z 4 und 6 nur im Umfang des Anlasses. Ist Z 5 offen, ein Anlass nach Z 4 oder 6 aber sicher, steht mindestens dieser Teil fest (`mindestensSoweit`); § 170 sagt für den Rest nichts Sicheres.
* **Z 7 nur bei Todesfällen ab 17. August 2015 (`ausstr_inventar_z7_stichtag`).**
* **Ein Inventar ersetzt die Vermögenserklärung (`ausstr_vermoegenserklaerung`).**

@nicht-modelliert 20003047/p169/t1/satz2: „Einer Annahme zu Gericht bedarf es nicht“ knüpft keine Rechtsfolge an eine Eingabe.

## Annahmen

* Ob eine Person „dazu berechtigt“ ist, ist außer bei Pflichtteilsberechtigten und Kurator eine Wertung; ebenso ob die Verlassenschaft erblos zufallen könnte.
* § 166 Abs 2 Satz 2 nennt nur eine notwendige Bedingung des Ausscheidens. Ist sie erfüllt, folgt daraus allein nichts.
* Ob „offensichtlich geringen Wertes“ auch Hausrat und Gebrauchsgegenstände einschränkt, ist offen.
* Beträge in Cent; der dreifache Einheitswert wird ohne Rundung gerechnet.

## Nicht modelliert

* **Vertretung, Gläubiger, Einantwortung:** `AussStrG.VertretungVerlassenschaft`, `AussStrG.Einantwortung`.
* Bewertung nach dem Liegenschaftsbewertungsgesetz selbst (`LBG`), Gebühren der Sachverständigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 165 bis 170 AußStrG, OGH RS0135476, RS0122722, RS0131966 (Inventar, Bewertung, Vermögenserklärung) | `ausstr_inventar_umfang`, `ausstr_ausscheiden166`, `ausstr_massstab167`

namespace AustrianLawLean.AussStrG.Inventar

open ABGB
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 165: Anlässe -/

/-- Wer nach § 165 Abs 1 Z 6 ein Inventar beantragt. -/
inductive Antragsteller165 where
  /-- Der Verlassenschaftskurator. -/
  | kurator
  /-- Ein Pflichtteilsberechtigter (§ 804 ABGB, RS0135476). -/
  | pflichtteilsberechtigter
  /-- Ein Erbe: § 803 ABGB setzt voraus, dass er die Inventarisierung beantragen kann, und schließt den Verzicht darauf im Voraus aus, § 804 ABGB gibt das Recht „auch“ dem
      Pflichtteilsberechtigten; dasselbe rechnet `ABGB.Erbantritt.kannInventarBeantragen`. -/
  | erbe
  /-- Eine andere Person; ob sie „dazu berechtigt“ ist, ist eine Wertung. -/
  | andere (dazuBerechtigt : Wertung)
  deriving DecidableEq, Repr

/-- Ist der Antragsteller zum Antrag berechtigt? -/
def antragBerechtigt165 : Antragsteller165 → Wertung
  | .kurator => .ja
  | .pflichtteilsberechtigter => .ja
  | .erbe => .ja
  | .andere w => w

/-- Die Anlässe des § 165 Abs 1 (alle Felder Pflichtfelder). -/
structure Anlass165 where
  /-- Z 1: Es wurde eine bedingte Erbantrittserklärung abgegeben. -/
  bedingteErklaerung : Bool
  /-- Z 2: Eine als pflichtteilsberechtigt in Frage kommende Person ist minderjährig. -/
  pflichtteilMinderjaehrig : Bool
  /-- Z 2: Sie benötigt aus anderen Gründen einen gesetzlichen Vertreter. -/
  pflichtteilVertreterAusAnderemGrund : Bool
  /-- Z 3: Die Absonderung der Verlassenschaft (§ 812 ABGB) wurde bewilligt. -/
  absonderungBewilligt : Bool
  /-- Z 4: Auf eine Nacherbschaft ist Bedacht zu nehmen. -/
  nacherbschaftZuBedenken : Bool
  /-- Z 4: Letztwillig wurde eine Privatstiftung errichtet. -/
  privatstiftungLetztwillig : Bool
  /-- Z 5: Die Verlassenschaft könnte dem Staat als erblos zufallen. -/
  koennteErblosZufallen : Wertung
  /-- Z 6: Antragsteller (`none`: kein Antrag). -/
  antrag : Option Antragsteller165
  /-- Z 7: Das Erbstatut beschränkt die Haftung des Erben auf den Wert der Verlassenschaft. -/
  erbstatutBeschraenktHaftung : Bool
  /-- Z 7: Der Erbe beschränkt die Haftung durch Erklärung darauf. -/
  erbeBeschraenktHaftungDurchErklaerung : Bool
  deriving DecidableEq, Repr

/-- Kein Anlass: Ausgangspunkt für Beispiele. -/
def musterAnlass : Anlass165 :=
  { bedingteErklaerung := false, pflichtteilMinderjaehrig := false, pflichtteilVertreterAusAnderemGrund := false, absonderungBewilligt := false,
    nacherbschaftZuBedenken := false, privatstiftungLetztwillig := false, koennteErblosZufallen := .nein, antrag := none,
    erbstatutBeschraenktHaftung := false, erbeBeschraenktHaftungDurchErklaerung := false }

/-- Wie weit das Inventar reicht. -/
inductive Umfang165 where
  /-- Ein Inventar ist zu errichten („wenn“). -/
  | vollstaendig
  /-- Ein Inventar ist nur insoweit zu errichten, als der Anlass reicht („soweit“, Z 4 und Z 6). -/
  | soweit
  /-- Mindestens im Umfang eines sicheren Anlasses nach Z 4 oder Z 6, ob ganz, ist offen (Z 5 offen). -/
  | mindestensSoweit
  /-- Kein Anlass. -/
  | keines
  | offen
  deriving DecidableEq, Repr

/-- Anlass Z 1 aus der Art der Erbantrittserklärung (§ 800 ABGB). -/
def istBedingt : Erbantritt.Art → Bool
  | .bedingt => true
  | .unbedingt => false

/-- **§ 165 Abs 1:** Ob und in welchem Umfang ein Inventar zu errichten ist. Z 7 gilt nur für Todesfälle ab 17. August 2015 (§ 207k Abs 3). Ohne Ergebnis vor 2005 (§ 205).
    * @key 20003047/p165/abs1/satz1
    * @key 20003047/p165/abs1/z1
    * @key 20003047/p165/abs1/z2
    * @key 20003047/p165/abs1/z3
    * @key 20003047/p165/abs1/z4
    * @key 20003047/p165/abs1/z5
    * @key 20003047/p165/abs1/z6
    * @key 20003047/p165/abs1/z7 -/
def umfang165 (todestag : Datum) (l : Anlass165) : Option Umfang165 :=
  if todestag.lt Geltung.inkrafttreten then none
  else
    let z7 := Geltung.standAb Geltung.fassungAb165z7 todestag = .geltendeFassung &&
      (l.erbstatutBeschraenktHaftung || l.erbeBeschraenktHaftungDurchErklaerung)
    let z6 := match l.antrag with
      | none => Wertung.nein
      | some a => antragBerechtigt165 a
    some (if l.bedingteErklaerung || l.pflichtteilMinderjaehrig || l.pflichtteilVertreterAusAnderemGrund || l.absonderungBewilligt || z7 then .vollstaendig
      else match l.koennteErblosZufallen with
        | .ja => .vollstaendig
        | .offen =>
          if l.nacherbschaftZuBedenken || l.privatstiftungLetztwillig || decide (z6 = .ja) then .mindestensSoweit else .offen
        | .nein =>
          if l.nacherbschaftZuBedenken || l.privatstiftungLetztwillig then .soweit
          else match z6 with
            | .ja => .soweit
            | .offen => .offen
            | .nein => .keines)

/-- Ist überhaupt ein Inventar (ganz oder in Teilen) zu errichten? Ein Teil ist auch dann sicher, wenn offen ist, ob es ganz zu errichten ist. -/
def inventarErforderlich (u : Umfang165) : Wertung :=
  match u with
  | .vollstaendig | .soweit | .mindestensSoweit => .ja
  | .keines => .nein
  | .offen => .offen

/-- **§ 165 Abs 2:** Sind die Verlassenschaftsgläubiger von Amts wegen aufzufordern (§ 174)? Die Bestimmung nennt nur den Fall der Z 1.
    * @key 20003047/p165/abs2 -/
def aufforderungVonAmtsWegen165 (bedingteErklaerung : Bool) : Ausgang := if bedingteErklaerung then .besteht else .nichtGeregelt

/-! ## § 166: Gegenstand des Inventars -/

/-- Ein Posten, um den es im Verzeichnis geht. -/
inductive Posten166 where
  /-- Eine körperliche Sache des Verstorbenen. -/
  | koerperlicheSache
  /-- Ein Recht des Verstorbenen. -/
  | recht (vererblich : Bool)
  /-- Eine Verbindlichkeit des Verstorbenen. -/
  | verbindlichkeit (vererblich : Bool)
  deriving DecidableEq, Repr

/-- **§ 166 Abs 1:** Gehört der Posten in das Verzeichnis? Körperliche Sachen und vererbliche Rechte und Verbindlichkeiten, bewertet zum Zeitpunkt des Todes (§ 531 ABGB).
    * @key 20003047/p166/abs1 -/
def gehoertInsVerzeichnis166 : Posten166 → Bool
  | .koerperlicheSache => true
  | .recht v => v
  | .verbindlichkeit v => v

/-- **§ 166 Abs 2 Satz 1:** Hat das Gericht über Aufnahme oder Ausscheiden zu entscheiden? Wenn die Zugehörigkeit bestritten wird.
    * @key 20003047/p166/abs2/satz1 -/
def gerichtEntscheidet166 (bestritten : Bool) : Ausgang := if bestritten then .besteht else .nichtGeregelt

/-- **§ 166 Abs 2 Satz 2:** Ist die Sache auszuscheiden? War sie zuletzt im Besitz des Verstorbenen, „nur dann“, wenn unbedenkliche Urkunden beweisen, dass sie nicht zur
    Verlassenschaft zählt: Fehlt der Beweis, ist das Ausscheiden ausgeschlossen; liegt er vor, sagt der Satz allein nichts. Sonst regelt der Satz nichts.
    * @key 20003047/p166/abs2/satz2 -/
def ausscheiden166 (zuletztImBesitzDesVerstorbenen : Bool) (urkundlichBewiesenNichtZugehoerig : Wertung) : Ausgang :=
  if !zuletztImBesitzDesVerstorbenen then .nichtGeregelt
  else match urkundlichBewiesenNichtZugehoerig with
    | .nein => .ausgeschlossen
    | .ja => .nichtGeregelt
    | .offen => .offen

/-- Aktiva aus einem Oder-Konto nach RS0131966: ohne Bescheinigung des Gegenteils nur der auf den Verstorbenen entfallende Anteil. Kein Ergebnis, wenn das Gegenteil
    bescheinigt ist, der Anteil fehlt oder sich nicht ohne Rest rechnen lässt. -/
def oderKontoAktiva (guthabenCent : Nat) (anteil : Option (Nat × Nat)) (gegenteilBescheinigt : Bool) : Option Nat :=
  if gegenteilBescheinigt then none
  else match anteil with
    | none => none
    | some (z, n) => if 0 < n ∧ z ≤ n ∧ guthabenCent * z % n = 0 then some (guthabenCent * z / n) else none

/-- Was Dritte nach § 166 Abs 3 zu dulden haben. -/
inductive Duldung166 where
  | zutritt
  | besichtigung
  | beschreibung
  deriving DecidableEq, Repr

/-- **§ 166 Abs 3:** Was ein Dritter an strittigen Gegenständen zur Feststellung der Zugehörigkeit zur Verlassenschaft zu gestatten hat.
    * @key 20003047/p166/abs3 -/
def duldungDritter166 (dritter strittigerGegenstand zurFeststellungDerZugehoerigkeit : Bool) : List Duldung166 :=
  if dritter && strittigerGegenstand && zurFeststellungDerZugehoerigkeit then [.zutritt, .besichtigung, .beschreibung] else []

/-! ## § 167: Bewertung -/

/-- Der Bewertungsmaßstab. -/
inductive Massstab167 where
  | verkehrswert
  | dreifacherEinheitswert
  | liegenschaftsbewertungsgesetz
  | offen
  deriving DecidableEq, Repr

/-- **§ 167 Abs 1 Satz 1 und Abs 2:** Bewegliche Sachen nach dem Verkehrswert; unbewegliche grundsätzlich nach dem dreifachen Einheitswert, nach dem
    Liegenschaftsbewertungsgesetz aber, wenn eine Partei es beantragt oder es im Interesse einer schutzberechtigten Person erforderlich ist.
    * @key 20003047/p167/abs1/satz1
    * @key 20003047/p167/abs2 -/
def massstab167 (beweglich antragEinerPartei : Bool) (schutzinteresseErfordert : Wertung) : Massstab167 :=
  if beweglich then .verkehrswert
  else if antragEinerPartei then .liegenschaftsbewertungsgesetz
  else match schutzinteresseErfordert with
    | .ja => .liegenschaftsbewertungsgesetz
    | .nein => .dreifacherEinheitswert
    | .offen => .offen

/-- **§ 167 Abs 2:** Der dreifache Einheitswert in Cent. -/
def dreifacherEinheitswert167 (einheitswertCent : Nat) : Nat := 3 * einheitswertCent

/-- Die bewegliche Sache, über die die Parteien Angaben machen. -/
inductive Sachart167 where
  | hausrat
  | gebrauchsgegenstand
  /-- Eine andere bewegliche Sache. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Lage nach § 167 Abs 1 Satz 2. -/
structure Angabenlage167 where
  art : Sachart167
  /-- Ist die Sache offensichtlich geringen Wertes? -/
  offensichtlichGeringerWert : Wertung
  /-- Unbestrittene Angaben aller Parteien. -/
  unbestritten : Bool
  /-- Unbedenkliche Angaben. -/
  unbedenklich : Bool
  /-- Der Gerichtskommissär oder das Gericht hat Bedenken gegen die Bewertung. -/
  bedenkenGegenBewertung : Bool
  /-- Das Interesse einer schutzberechtigten Person erfordert einen Sachverständigen. -/
  schutzinteresseErfordertSachverstaendigen : Wertung
  /-- Andere besondere Umstände erfordern einen Sachverständigen. -/
  besondereUmstaendeErfordernSachverstaendigen : Wertung
  deriving DecidableEq, Repr

/-- **§ 167 Abs 1 Satz 2:** Dürfen die Angaben der Parteien der Bewertung zugrunde gelegt werden? Bei anderen Sachen nur bei offensichtlich geringem Wert. Ob das auch für
    Hausrat und Gebrauchsgegenstände gilt, ist offen: Sind sie nicht offensichtlich gering, ist die Antwort offen. Nicht, wenn die Angaben bestritten oder bedenklich sind,
    der Gerichtskommissär oder das Gericht Bedenken hat oder ein Sachverständiger erforderlich ist.
    * @key 20003047/p167/abs1/satz2 -/
def angabenZugrundelegbar167 (l : Angabenlage167) : Wertung :=
  let wert := match l.art with
    | .andere => l.offensichtlichGeringerWert
    | .hausrat | .gebrauchsgegenstand => match l.offensichtlichGeringerWert with
      | .ja => .ja
      | _ => .offen
  Wertung.und (Wertung.ofBool (l.unbestritten && l.unbedenklich && !l.bedenkenGegenBewertung))
    (Wertung.und wert (Wertung.nicht (Wertung.oder l.schutzinteresseErfordertSachverstaendigen l.besondereUmstaendeErfordernSachverstaendigen)))

/-- **§ 167 Abs 3:** Sind die Schulden mit Rückstand und Nebengebühren zum Todestag anzuführen? Nur, „sofern dies ohne weitläufige Erhebungen und großen Zeitverlust möglich ist“.
    * @key 20003047/p167/abs3 -/
def schuldenAnzufuehren167 (ohneWeitlaeufigeErhebungenMoeglich : Wertung) : Ausgang :=
  match ohneWeitlaeufigeErhebungenMoeglich with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 167 Abs 3:** Der anzuführende Betrag: Rückstände samt Nebengebühren, in Cent. -/
def schuldBetrag167 (rueckstandCent nebengebuehrenCent : Nat) : Nat := rueckstandCent + nebengebuehrenCent

/-! ## § 168: Verfahren zur Errichtung -/

/-- **§ 168 Abs 1 Satz 1:** Der Gerichtskommissär hat bei der Errichtung des Inventars die Befugnisse der Todesfallaufnahme (§ 146 Abs 1,
    `AussStrG.Todesfallverfahren.oeffnenBefugt`): Zum Zweck des Inventars öffnen, unter Beiziehung zweier volljähriger Vertrauenspersonen; ohne sie ausgeschlossen. Ohne den Zweck sagt
    § 146 Abs 1 nichts (`nichtGeregelt`).
    * @key 20003047/p168/abs1/satz1 -/
def oeffnenBeiInventar168 (zumZweckDesInventars : Bool) (beigezogen : List Todesfallverfahren.Vertrauensperson) : Ausgang :=
  Todesfallverfahren.oeffnenBefugt zumZweckDesInventars beigezogen

/-- **§ 168 Abs 1 Satz 2:** Dürfen Pflichtteilsberechtigte der Schätzung beiwohnen und sich äußern? Der Satz gilt für Verfahren, die nach dem 31. Dezember 2016 anhängig
    wurden (§ 207k Abs 2); davor und für andere Personen regelt er nichts.
    * @key 20003047/p168/abs1/satz2 -/
def schaetzungBeiwohnen168 (anhaengig : Datum) (pflichtteilsberechtigt : Bool) : Option Ausgang :=
  if anhaengig.lt Geltung.inkrafttreten then none
  else some (if Geltung.standAb Geltung.fassungAb168Aeusserung anhaengig = .geltendeFassung && pflichtteilsberechtigt then .besteht else .nichtGeregelt)

/-- **§ 168 Abs 2 Satz 1:** Sachverständige auch außerhalb des Sprengels und Aufforderung zur direkten Zahlung der Gebühren, zum Zweck eines Inventars.
    * @key 20003047/p168/abs2/satz1 -/
def beiziehung168 (zumZweckDesInventars : Bool) : Ausgang := if zumZweckDesInventars then .besteht else .nichtGeregelt

/-- **§ 168 Abs 2 Satz 2:** Unterbleibt der Beschluss über die Gebühren? Bei direkter Entrichtung; dann ist er ausgeschlossen.
    * @key 20003047/p168/abs2/satz2 -/
def gebuehrenbeschluss168 (direktEntrichtet : Bool) : Ausgang := if direktEntrichtet then .ausgeschlossen else .nichtGeregelt

/-- Wer Kosten trägt. -/
inductive Kostentraeger168 where
  | verlassenschaft
  deriving DecidableEq, Repr

/-- **§ 168 Abs 3:** Die Kosten der Errichtung eines Inventars trägt die Verlassenschaft. Für andere Kosten sagt der Absatz nichts (`none`).
    * @key 20003047/p168/abs3 -/
def kostenInventar168 (kostenDerErrichtung : Bool) : Option Kostentraeger168 := if kostenDerErrichtung then some .verlassenschaft else none

/-! ## §§ 169 und 170: Übermittlung und Vermögenserklärung -/

/-- Wie zu übermitteln ist. -/
inductive Uebermittlung169 where
  | ohneZustellnachweis
  deriving DecidableEq, Repr

/-- **§ 169 Satz 1:** Das Inventar ist den Parteien ohne Zustellnachweis zu übermitteln.
    * @key 20003047/p169/t1/satz1 -/
def uebermittlung169 (partei : Bool) : Option Uebermittlung169 := if partei then some .ohneZustellnachweis else none

/-- **§ 170 Satz 1:** Hat der Erbe eine Vermögenserklärung abzugeben? Wenn kein Inventar zu errichten ist; ist eines vollständig zu errichten, sagt der Satz nichts. Reicht das
    Inventar nur soweit wie der Anlass oder ist offen, wie weit es reicht, ist für den Rest offen.
    * @key 20003047/p170/t1/satz1 -/
def vermoegenserklaerung170 (u : Umfang165) : Ausgang :=
  match u with
  | .keines => .besteht
  | .vollstaendig => .nichtGeregelt
  | .soweit | .mindestensSoweit | .offen => .offen

/-- Die Vermögenserklärung nach § 170 Satz 1. -/
structure Vermoegenserklaerung170 where
  /-- Alle Bestandteile wie in einem Inventar beschrieben. -/
  beschrieben : Bool
  /-- Bewertet. -/
  bewertet : Bool
  unterschriftErbe : Bool
  unterschriftVertreter : Bool
  deriving DecidableEq, Repr

/-- **§ 170 Satz 1:** Vollständig, wenn das Vermögen beschrieben, bewertet und durch Unterschrift des Erben oder seines Vertreters bekräftigt ist. -/
def erklaerungVollstaendig170 (e : Vermoegenserklaerung170) : Bool :=
  e.beschrieben && e.bewertet && (e.unterschriftErbe || e.unterschriftVertreter)

/-- **§ 170 Satz 2:** Hinweis auf die strafrechtlichen Folgen einer wahrheitswidrigen Erklärung.
    * @key 20003047/p170/t1/satz2 -/
def hinweisStrafrecht170 (gibtErklaerungAb : Bool) : Ausgang := if gibtErklaerungAb then .besteht else .nichtGeregelt

/-- Das Verzeichnis, das in der Abhandlung steht. -/
inductive Verzeichnis170 where
  | inventar
  /-- Ein Inventar im Umfang des Anlasses; was an die Stelle für den Rest tritt, ist offen. -/
  | inventarSoweit
  | vermoegenserklaerung
  | offen
  deriving DecidableEq, Repr

/-- **§ 170 Satz 3:** Die Vermögenserklärung tritt in der Abhandlung an die Stelle des Inventars, wenn keines zu errichten ist.
    * @key 20003047/p170/t1/satz3 -/
def verzeichnis170 (u : Umfang165) : Verzeichnis170 :=
  match u with
  | .vollstaendig => .inventar
  | .soweit | .mindestensSoweit => .inventarSoweit
  | .keines => .vermoegenserklaerung
  | .offen => .offen

/-! ## Sätze -/

private def musterUmfang (l : Anlass165) : Option Umfang165 := umfang165 ⟨2026, 1, 1⟩ l

/-- **§ 165 Abs 1:** Je Anlass einer; „wenn“ führt zum ganzen Inventar, „soweit“ nur zum Teil; ohne Anlass keines. -/
theorem ausstr_inventar_umfang :
    musterUmfang musterAnlass = some .keines ∧ musterUmfang { musterAnlass with bedingteErklaerung := true } = some .vollstaendig ∧
    musterUmfang { musterAnlass with pflichtteilMinderjaehrig := true } = some .vollstaendig ∧
    musterUmfang { musterAnlass with pflichtteilVertreterAusAnderemGrund := true } = some .vollstaendig ∧
    musterUmfang { musterAnlass with absonderungBewilligt := true } = some .vollstaendig ∧
    musterUmfang { musterAnlass with nacherbschaftZuBedenken := true } = some .soweit ∧
    musterUmfang { musterAnlass with privatstiftungLetztwillig := true } = some .soweit ∧
    musterUmfang { musterAnlass with koennteErblosZufallen := .ja } = some .vollstaendig ∧
    musterUmfang { musterAnlass with koennteErblosZufallen := .offen } = some .offen ∧
    musterUmfang { musterAnlass with antrag := some .kurator } = some .soweit ∧
    musterUmfang { musterAnlass with antrag := some .pflichtteilsberechtigter } = some .soweit ∧
    musterUmfang { musterAnlass with antrag := some .erbe } = some .soweit ∧
    musterUmfang { musterAnlass with koennteErblosZufallen := .offen, nacherbschaftZuBedenken := true } = some .mindestensSoweit ∧
    musterUmfang { musterAnlass with koennteErblosZufallen := .offen, privatstiftungLetztwillig := true } = some .mindestensSoweit ∧
    musterUmfang { musterAnlass with koennteErblosZufallen := .offen, antrag := some .kurator } = some .mindestensSoweit ∧
    musterUmfang { musterAnlass with koennteErblosZufallen := .offen, antrag := some (.andere .offen) } = some .offen ∧
    musterUmfang { musterAnlass with koennteErblosZufallen := .offen, antrag := some (.andere .nein) } = some .offen ∧
    musterUmfang { musterAnlass with antrag := some (.andere .ja) } = some .soweit ∧
    musterUmfang { musterAnlass with antrag := some (.andere .nein) } = some .keines ∧
    musterUmfang { musterAnlass with antrag := some (.andere .offen) } = some .offen ∧
    musterUmfang { musterAnlass with erbstatutBeschraenktHaftung := true } = some .vollstaendig ∧
    musterUmfang { musterAnlass with erbeBeschraenktHaftungDurchErklaerung := true } = some .vollstaendig ∧
    musterUmfang { musterAnlass with bedingteErklaerung := true, antrag := some .kurator } = some .vollstaendig := by decide

/-- **§ 207k Abs 3 und § 205:** Z 7 ab dem 17. August 2015 (beide Randtage); vor 2005 keine Antwort, ab dem 1. Jänner 2005 eine. -/
theorem ausstr_inventar_z7_stichtag :
    umfang165 ⟨2015, 8, 16⟩ { musterAnlass with erbstatutBeschraenktHaftung := true } = some .keines ∧
    umfang165 ⟨2015, 8, 17⟩ { musterAnlass with erbstatutBeschraenktHaftung := true } = some .vollstaendig ∧
    umfang165 ⟨2015, 8, 16⟩ { musterAnlass with bedingteErklaerung := true } = some .vollstaendig ∧
    umfang165 ⟨2004, 12, 31⟩ { musterAnlass with bedingteErklaerung := true } = none ∧
    umfang165 ⟨2005, 1, 1⟩ musterAnlass = some .keines := by decide

/-- **§ 165 Abs 1 und Abs 2:** Die Umfänge heißen ein Inventar; die Gläubigeraufforderung von Amts wegen regelt die Bestimmung für Z 1; die bedingte Erklärung ist der Anlass Z 1. -/
theorem ausstr_inventar_folgen :
    inventarErforderlich .vollstaendig = .ja ∧ inventarErforderlich .soweit = .ja ∧ inventarErforderlich .mindestensSoweit = .ja ∧ inventarErforderlich .keines = .nein ∧ inventarErforderlich .offen = .offen ∧
    aufforderungVonAmtsWegen165 true = .besteht ∧ aufforderungVonAmtsWegen165 false = .nichtGeregelt ∧ istBedingt .bedingt = true ∧ istBedingt .unbedingt = false := by decide

/-- **§ 166:** Was in das Verzeichnis gehört und wer bestrittene Zugehörigkeit entscheidet; die Pflicht Dritter trifft nur Dritte bei strittigen Gegenständen. -/
theorem ausstr_verzeichnis166 :
    gehoertInsVerzeichnis166 .koerperlicheSache = true ∧ gehoertInsVerzeichnis166 (.recht true) = true ∧ gehoertInsVerzeichnis166 (.recht false) = false ∧
    gehoertInsVerzeichnis166 (.verbindlichkeit true) = true ∧ gehoertInsVerzeichnis166 (.verbindlichkeit false) = false ∧
    gerichtEntscheidet166 true = .besteht ∧ gerichtEntscheidet166 false = .nichtGeregelt ∧
    duldungDritter166 true true true = [.zutritt, .besichtigung, .beschreibung] ∧ duldungDritter166 false true true = [] ∧
    duldungDritter166 true false true = [] ∧ duldungDritter166 true true false = [] := by decide

/-- **§ 166 Abs 2 Satz 2:** Im Besitz des Verstorbenen ohne Urkundenbeweis bleibt die Sache im Inventar. -/
theorem ausstr_ausscheiden166 :
    ausscheiden166 true .nein = .ausgeschlossen ∧ ausscheiden166 true .ja = .nichtGeregelt ∧ ausscheiden166 true .offen = .offen ∧
    ausscheiden166 false .nein = .nichtGeregelt ∧ ausscheiden166 false .ja = .nichtGeregelt := by decide

/-- **RS0131966:** Zwei Kontoinhaber, die Hälfte; ohne Anteil, bei Bescheinigung oder mit Rest keine Zahl. -/
theorem ausstr_oder_konto :
    oderKontoAktiva 1000000 (some (1, 2)) false = some 500000 ∧ oderKontoAktiva 1000000 (some (1, 2)) true = none ∧
    oderKontoAktiva 1000000 none false = none ∧ oderKontoAktiva 1001 (some (1, 2)) false = none ∧
    oderKontoAktiva 1000000 (some (3, 2)) false = none ∧ oderKontoAktiva 1000000 (some (1, 0)) false = none ∧
    oderKontoAktiva 1000000 (some (1, 1)) false = some 1000000 ∧
    oderKontoAktiva 1000000 (some (0, 0)) false = none ∧ oderKontoAktiva 10 (some (3, 5)) false = some 6 := by decide

/-- **§ 167 Abs 1 und 2:** Beweglich immer nach Verkehrswert; unbeweglich nach dreifachem Einheitswert, ein Antrag oder Schutzinteresse führt zum Liegenschaftsbewertungsgesetz. -/
theorem ausstr_massstab167 :
    massstab167 true true .ja = .verkehrswert ∧ massstab167 false false .nein = .dreifacherEinheitswert ∧
    massstab167 false true .nein = .liegenschaftsbewertungsgesetz ∧ massstab167 false false .ja = .liegenschaftsbewertungsgesetz ∧
    massstab167 false false .offen = .offen ∧ dreifacherEinheitswert167 2500000 = 7500000 ∧ schuldBetrag167 100000 2500 = 102500 ∧
    schuldenAnzufuehren167 .ja = .besteht ∧ schuldenAnzufuehren167 .nein = .ausgeschlossen ∧ schuldenAnzufuehren167 .offen = .offen := by decide

def musterAngaben : Angabenlage167 :=
  { art := .andere, offensichtlichGeringerWert := .ja, unbestritten := true, unbedenklich := true, bedenkenGegenBewertung := false,
    schutzinteresseErfordertSachverstaendigen := .nein, besondereUmstaendeErfordernSachverstaendigen := .nein }

/-- **§ 167 Abs 1 Satz 2:** Jede Voraussetzung einzeln. -/
theorem ausstr_angaben167 :
    angabenZugrundelegbar167 musterAngaben = .ja ∧ angabenZugrundelegbar167 { musterAngaben with offensichtlichGeringerWert := .nein } = .nein ∧
    angabenZugrundelegbar167 { musterAngaben with art := .hausrat, offensichtlichGeringerWert := .nein } = .offen ∧
    angabenZugrundelegbar167 { musterAngaben with art := .gebrauchsgegenstand, offensichtlichGeringerWert := .nein } = .offen ∧
    angabenZugrundelegbar167 { musterAngaben with art := .hausrat } = .ja ∧
    angabenZugrundelegbar167 { musterAngaben with unbestritten := false } = .nein ∧
    angabenZugrundelegbar167 { musterAngaben with unbedenklich := false } = .nein ∧
    angabenZugrundelegbar167 { musterAngaben with bedenkenGegenBewertung := true } = .nein ∧
    angabenZugrundelegbar167 { musterAngaben with schutzinteresseErfordertSachverstaendigen := .ja } = .nein ∧
    angabenZugrundelegbar167 { musterAngaben with besondereUmstaendeErfordernSachverstaendigen := .ja } = .nein ∧
    angabenZugrundelegbar167 { musterAngaben with besondereUmstaendeErfordernSachverstaendigen := .offen } = .offen := by decide

/-- **§ 168:** Befugnis wie bei der Todesfallaufnahme, Schätzung, Gebühren. -/
theorem ausstr_verfahren168 :
    oeffnenBeiInventar168 true [⟨true, false⟩, ⟨true, true⟩] = .besteht ∧ oeffnenBeiInventar168 false [⟨true, false⟩, ⟨true, true⟩] ≠ .besteht ∧
    oeffnenBeiInventar168 true [] = .ausgeschlossen ∧ schaetzungBeiwohnen168 ⟨2016, 12, 31⟩ true = some .nichtGeregelt ∧
    schaetzungBeiwohnen168 ⟨2017, 1, 1⟩ true = some .besteht ∧ schaetzungBeiwohnen168 ⟨2017, 1, 1⟩ false = some .nichtGeregelt ∧
    schaetzungBeiwohnen168 ⟨2004, 12, 31⟩ true = none ∧ beiziehung168 true = .besteht ∧ beiziehung168 false = .nichtGeregelt ∧
    gebuehrenbeschluss168 true = .ausgeschlossen ∧ gebuehrenbeschluss168 false = .nichtGeregelt := by decide

/-- **§§ 169 und 170:** Übermittlung an Parteien; ohne Inventar die Vermögenserklärung, vom Erben oder Vertreter unterschrieben, sie tritt an die Stelle. -/
theorem ausstr_vermoegenserklaerung :
    uebermittlung169 true = some .ohneZustellnachweis ∧ uebermittlung169 false = none ∧
    vermoegenserklaerung170 .keines = .besteht ∧ vermoegenserklaerung170 .vollstaendig = .nichtGeregelt ∧ vermoegenserklaerung170 .soweit = .offen ∧
    vermoegenserklaerung170 .mindestensSoweit = .offen ∧ vermoegenserklaerung170 .offen = .offen ∧ kostenInventar168 true = some .verlassenschaft ∧ kostenInventar168 false = none ∧
    erklaerungVollstaendig170 ⟨true, true, true, false⟩ = true ∧ erklaerungVollstaendig170 ⟨true, true, false, true⟩ = true ∧
    erklaerungVollstaendig170 ⟨true, true, false, false⟩ = false ∧ erklaerungVollstaendig170 ⟨false, true, true, false⟩ = false ∧
    erklaerungVollstaendig170 ⟨true, false, true, false⟩ = false ∧ hinweisStrafrecht170 true = .besteht ∧ hinweisStrafrecht170 false = .nichtGeregelt ∧
    verzeichnis170 .vollstaendig = .inventar ∧ verzeichnis170 .soweit = .inventarSoweit ∧ verzeichnis170 .mindestensSoweit = .inventarSoweit ∧
    verzeichnis170 .keines = .vermoegenserklaerung ∧ verzeichnis170 .offen = .offen := by decide

end AustrianLawLean.AussStrG.Inventar
