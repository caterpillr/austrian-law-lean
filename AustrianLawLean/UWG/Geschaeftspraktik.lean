import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Unlautere Geschäftspraktiken (§§ 1, 1a, 2, 39 UWG samt Anhang)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. UWG (Gesetzesnummer `10002665`): § 1 (`NOR40279746`), § 1a (`NOR40279747`),
§ 2 (`NOR40279748`), § 39 (`NOR12033612`), Anhang (Anl. 1, `NOR40279754`). Die Fassungen von § 1, § 1a,
§ 2 und Anhang gelten seit 27. September 2026 (BGBl. I Nr. 58/2026).

Zitate:
* **§ 1 Abs 1 UWG:** „Wer im geschäftlichen Verkehr 1. eine unlautere Geschäftspraktik oder sonstige
  unlautere Handlung anwendet, die geeignet ist, den Wettbewerb zum Nachteil von Unternehmen nicht nur
  unerheblich zu beeinflussen, oder 2. eine unlautere Geschäftspraktik anwendet, die den Erfordernissen
  der beruflichen Sorgfalt widerspricht und in Bezug auf das jeweilige Produkt geeignet ist, das
  wirtschaftliche Verhalten des Durchschnittsverbrauchers, den sie erreicht oder an den sie sich
  richtet, wesentlich zu beeinflussen, kann auf Unterlassung und bei Verschulden auf Schadenersatz im
  Sinne des § 16 in Anspruch genommen werden.“
* **§ 1 Abs 2 UWG:** „Wendet sich eine Geschäftspraktik an eine Gruppe von Verbrauchern, so ist
  Durchschnittsverbraucher das durchschnittliche Mitglied dieser Gruppe. Geschäftspraktiken gegenüber
  Verbrauchern, die voraussichtlich in einer für den Unternehmer vernünftigerweise vorhersehbaren Art
  und Weise das wirtschaftliche Verhalten nur einer eindeutig identifizierbaren Gruppe von Verbrauchern
  wesentlich beeinflussen, die auf Grund von geistigen oder körperlichen Gebrechen, Alter oder
  Leichtgläubigkeit im Hinblick auf diese Praktiken oder die ihnen zugrundeliegenden Produkte besonders
  schutzbedürftig sind, sind aus der Sicht eines durchschnittlichen Mitglieds dieser Gruppe zu
  beurteilen.“
* **§ 1 Abs 3 UWG:** „Unlautere Geschäftspraktiken sind insbesondere solche, die 1. aggressiv im Sinne
  des § 1a oder 2. irreführend im Sinne des § 2 sind.“
* **§ 1 Abs 5 UWG:** „Der Unternehmer hat in Verfahren auf Unterlassung oder Schadenersatz nach Abs. 1
  bis 3 die Richtigkeit der Tatsachenbehauptungen im Zusammenhang mit einer Geschäftspraktik zu
  beweisen, wenn ein solches Verlangen unter Berücksichtigung der berechtigten Interessen des
  Unternehmers und anderer Marktteilnehmer wegen der Umstände des Einzelfalls angemessen erscheint.“
* **§ 1a Abs 1 UWG:** „Eine Geschäftspraktik gilt als aggressiv, wenn sie geeignet ist, die
  Entscheidungs- oder Verhaltensfreiheit des Marktteilnehmers in Bezug auf das Produkt durch
  Belästigung, Nötigung, oder durch unzulässige Beeinflussung wesentlich zu beeinträchtigen und ihn
  dazu zu veranlassen, eine geschäftliche Entscheidung zu treffen, die er andernfalls nicht getroffen
  hätte.“
* **§ 1a Abs 3 und 4 UWG:** „Jedenfalls als aggressiv gelten die im Anhang unter Z 24 bis 31a
  angeführten Geschäftspraktiken.“ und „Jedenfalls als aggressiv gilt auch die im Anhang unter Z 32
  genannte Geschäftspraktik. Vereinbarungen darüber sind absolut nichtig.“
* **§ 2 Abs 1 UWG:** „Eine Geschäftspraktik gilt als irreführend, wenn sie unrichtige Angaben (§ 39)
  enthält oder sonst geeignet ist, einen Marktteilnehmer in Bezug auf das Produkt über einen oder
  mehrere der folgenden Punkte derart zu täuschen, dass dieser dazu veranlasst wird, eine
  geschäftliche Entscheidung zu treffen, die er andernfalls nicht getroffen hätte: 1. das Vorhandensein
  oder die Art des Produkts; 2. die wesentlichen Merkmale des Produkts […] 4. den Preis, die Art der
  Preisberechnung oder das Vorhandensein eines besonderen Preisvorteils; […]“ (weiter Z 3, 5, 6, 7).
* **§ 2 Abs 2 UWG:** „Jedenfalls als irreführend gelten die im Anhang unter Z 1 bis 23j angeführten
  Geschäftspraktiken.“
* **§ 2 Abs 4 UWG:** „Eine Geschäftspraktik gilt auch als irreführend, wenn sie 1. unter
  Berücksichtigung aller tatsächlichen Umstände und der Beschränkungen des Kommunikationsmediums
  wesentliche Informationen vorenthält, die der Marktteilnehmer benötigt, um eine informierte
  geschäftliche Entscheidung zu treffen, oder 2. wesentliche Informationen gemäß Z 1 unter
  Berücksichtigung der darin beschriebenen Einzelheiten verheimlicht, oder auf unklare, unverständliche,
  zweideutige Weise oder nicht rechtzeitig bereitstellt oder ihren kommerziellen Zweck nicht kenntlich
  macht, sofern dieser sich nicht unmittelbar aus den Umständen ergibt und somit geeignet ist, einen
  Marktteilnehmer zu einer geschäftlichen Entscheidung zu veranlassen, die er andernfalls nicht
  getroffen hätte.“
* **§ 2 Abs 6 UWG:** „Bei einer Aufforderung an Verbraucher zum Kauf gelten folgende Informationen als
  wesentlich im Sinne des Abs. 4, sofern sich diese Informationen nicht unmittelbar aus den Umständen
  ergeben: 1. die wesentlichen Merkmale des Produkts in dem für das Medium und das Produkt
  angemessenen Umfang; 2. Name und geographische Anschrift des Unternehmens und gegebenenfalls des
  Unternehmens, für das gehandelt wird; 3. der Preis einschließlich aller Steuern und Abgaben oder,
  wenn dieser vernünftigerweise nicht im Voraus berechnet werden kann, die Art seiner Berechnung; 4.
  gegebenenfalls Fracht-, Liefer- und Zustellkosten oder, wenn diese vernünftigerweise nicht im Voraus
  berechnet werden können, die Tatsache, dass solche zusätzlichen Kosten anfallen können; 5. die
  Zahlungs-, Liefer- und Leistungsbedingungen, falls sie von den Erfordernissen der beruflichen
  Sorgfalt abweichen; 6. gegebenenfalls das Bestehen eines Rücktritts- oder Widerrufsrechts; 7. bei
  Anbieten von Produkten auf Online-Marktplätzen die Information des Anbieters eines
  Online-Marktplatzes, ob es sich bei einem Dritten, der Produkte auf diesem Online-Marktplatz anbietet,
  um einen Unternehmer handelt oder nicht, auf der Grundlage der Erklärung dieses Dritten gegenüber dem
  Anbieter des Online-Marktplatzes.“
* **§ 39 Abs 1 UWG:** „Als Behauptungen und Angaben im Sinne dieses Gesetzes sind auch bildliche
  Darstellungen und sonstige Veranstaltungen anzusehen, die wörtliche Angaben zu ersetzen bestimmt und
  geeignet sind.“
* **Anhang UWG (Auszug):** „2a. Anbringen eines Nachhaltigkeitssiegels, das nicht auf einem
  Zertifizierungssystem beruht oder nicht von staatlichen Stellen festgesetzt wurde.“ „7. Die
  unrichtige Behauptung, dass das Produkt nur eine sehr begrenzte Zeit oder nur eine sehr begrenzte
  Zeit zu bestimmten Bedingungen verfügbar sein werde, um so den Verbraucher zu einer sofortigen
  Entscheidung zu verleiten, so dass er weder Zeit noch Gelegenheit hat, eine informierte Entscheidung
  zu treffen.“ „20. Die Beschreibung eines Produktes als „gratis“, „umsonst“, „kostenfrei“ oder
  ähnlich, obwohl der Umworbene weitergehende Kosten als die Kosten zu tragen hat, die im Rahmen des
  Eingehens auf die Geschäftspraktik und für die Abholung oder Lieferung der Ware unvermeidbar sind.“
  „29. Die Aufforderung des Verbrauchers zur sofortigen oder späteren Zahlung oder zur Rücksendung oder
  Verwahrung von Produkten, die der Unternehmer ohne Veranlassung des Verbrauchers geliefert hat
  (unbestellte Waren und Dienstleistungen).“ Die Überschriften gliedern den Anhang in „Irreführende
  Geschäftspraktiken“ (Z 1 bis 23j) und „Aggressive Geschäftspraktiken“ (Z 24 bis 32).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "UWG §2" --gericht Justiz` (736 Treffer, 10 gezeigt). Nur was im Wortlaut
steht:
* **RS0121669 (OGH):** »Unvollständige Angaben verstoßen gegen § 2 UWG, wenn durch das Verschweigen
  wesentlicher Umstände ein falscher Gesamteindruck hervorgerufen wird, so dass die Unvollständigkeit
  geeignet ist, das Publikum in für den Kaufentschluss erheblicher Weise irrezuführen.« Das Modell
  übersetzt das in den Parameter `veranlasstEntscheidung` neben den fehlenden Informationen; der
  Rechtssatz betrifft § 2 in der Fassung vor dem 27. September 2026 (Anwendung auf die neue Fassung
  ist **Analogie**).

Abfragen `ris.py judikatur "UWG Anh" --gericht Justiz` (17 Treffer) und im RIS Entscheidungstexte; dazu
die Richtlinie (EUR-Lex, CELEX 32005L0029). Im Wortlaut:
* **RS0123062 (OGH, 4 Ob 177/07v vom 22.1.2008, zuletzt 4 Ob 68/18f):** »Seit der UWG-Novelle 2007 muss
  in folgender Reihenfolge geprüft werden, ob eine Geschäftspraktik unlauter ist: Fällt sie unter die
  „Liste“ des Anhangs? Wenn nein: Liegt sonst eine aggressive (§ 1a UWG) oder irreführende (§ 2 UWG)
  Geschäftspraktik vor? Wenn nein: Fällt sie unter die Generalklausel des § 1 UWG?« Das stützt
  `schwarze_liste_geht_vor`; zum Unterlassungsanspruch nach § 1 Abs 1 Z 2 sagt der Rechtssatz nichts.
* **RS0135297 (OGH, 4 Ob 76/24s vom 17.12.2024, zu Z 20):** nennt Z 20 „das per se Verbot“.
* **Richtlinie 2005/29/EG, Art 5 Abs 5:** „Anhang I enthält eine Liste jener Geschäftspraktiken, die unter
  allen Umständen als unlauter anzusehen sind.“ **Erwägungsgrund 17:** „Hierbei handelt es sich um die
  einzigen Geschäftspraktiken, die ohne eine Beurteilung des Einzelfalls anhand der Bestimmungen der
  Artikel 5 bis 9 als unlauter gelten können.“
* **EuGH, 19.9.2013, C-435/11 (CHS Tour Services), Rn 38** (EUR-Lex, CELEX 62011CJ0435, deutsche Fassung,
  abgefragt am 6. Dezember 2026): „Schließlich enthält die Richtlinie über unlautere Geschäftspraktiken in
  Anhang I eine abschließende Liste von 31 Geschäftspraktiken, die nach ihrem Art. 5 Abs. 5 „unter allen
  Umständen“ als unlauter anzusehen sind. Folglich können, wie es im 17. Erwägungsgrund der Richtlinie
  ausdrücklich heißt, nur diese Geschäftspraktiken ohne eine Beurteilung des Einzelfalls anhand der
  Bestimmungen der Art. 5 bis 9 der Richtlinie als unlauter gelten“. Ebenso **EuGH, 3.4.2014, C-515/12
  (4finance), Rn 31** (CELEX 62012CJ0515): Anhang I umfasst Geschäftspraktiken, „die unter allen Umständen
  unlauter sind und daher ohne eine Beurteilung des Einzelfalls anhand der Bestimmungen der Art. 5 bis 9
  der Richtlinie als unlauter gelten können“. Art 5 Abs 2 der Richtlinie (berufliche Sorgfalt und
  wesentliche Beeinflussung) gehört zu diesen Bestimmungen; § 1 Abs 1 Z 2 UWG gibt ihn wieder.
* **OGH, 29.5.2018, 4 Ob 68/18f (Z 29, Anhang), ECLI:AT:OGH0002:2018:0040OB00068.18F.0529.000
  (`JJT_20180529_OGH0002_0040OB00068_18F0000_000`, Rechtliche Beurteilung 1.):** »Nach den
  unionsrechtlichen Vorgaben gelten die im Anhang zum UWG genannten Geschäftspraktiken jedenfalls als unlauter, ohne dass eine weitere Beurteilung nach den allgemeinen Verbotsnormen erforderlich wäre (4 Ob 183/13k).« Das gilt nach dem Wortlaut für den ganzen Anhang einschließlich der aggressiven Z 29. Dass die Sorgfaltswidrigkeit und die wesentliche Beeinflussung des § 1 Abs 1 Z 2 UWG gemeint sind, steht dort nicht ausdrücklich (die »allgemeinen Verbotsnormen« sind nicht einzeln benannt); die
  Generalklausel mit Z 2 gehört dazu (**Auslegung**).
* **OGH, 11.8.2015, 4 Ob 121/15w (Forellenfilets, Z 2 und Z 4), ECLI:AT:OGH0002:2015:0040OB00121.15W.0811.000
  (`JJT_20150811_OGH0002_0040OB00121_15W0000_000`, A.1.):** »Eine weitere Prüfung von
  Tatbestandsvoraussetzungen oder Abwägungen im Einzelfall ist daher nicht erforderlich. Dementsprechend
  entfällt auch die Prüfung der Spürbarkeit gemäß § 1 Abs 1 UWG sowie die Relevanzprüfung nach § 2 Abs 1
  UWG. Somit sind auch Geschäftspraktiken unterhalb der Erheblichkeitsschwelle als unlauter zu
  qualifizieren«. Enger **OGH, 28.9.2021, 4 Ob 86/21g (Z 7), Rn 51** (ECLI:AT:OGH0002:2021:E133084,
  `JJT_20210928_OGH0002_0040OB00086_21G0000_000`), der 4 Ob 121/15w zitiert, aber nur sagt: »ebenso
  entfällt die Relevanzprüfung nach § 2 Abs 1 UWG«. Diese Entscheidungen sprechen von der Spürbarkeit
  nach § 1 Abs 1 UWG (nur 4 Ob 121/15w) und von § 2 Abs 1 (Relevanz), nicht ausdrücklich von der
  beruflichen Sorgfalt nach § 1 Abs 1 Z 2.
* **OGH, 17.12.2024, 4 Ob 76/24s (Z 20)** (`JJT_20241217_OGH0002_0040OB00076_24S0000_000`, Rn 20): »Nach Z 20
  des Anhangs zum UWG ist eine irreführende Geschäftspraktik, die unter allen Umständen als unlauter gilt«.
* **Issue 29, Stand 9. 12. 2026:** Eine inländische Entscheidung, die § 1 Abs 1 Z 2 UWG bei einer Praktik
  des Anhangs ausdrücklich nennt, wurde nicht gefunden (Volltextsuche OGH und OLG im RIS; Suchworte Anhang,
  jedenfalls unlauter, per se, schwarze Liste, berufliche Sorgfalt, Spürbarkeit). Die drei Entscheidungen
  oben tragen die Lesart des Modells (`anspruchZ2`, siehe Spannungen) für die Ziffern des Anhangs I der
  Richtlinie; für die Z 31a und Z 32 (nicht im Anhang I) gibt es nichts.

## Spannungen

### Bei Praktiken des Anhangs verlangt der Wortlaut von § 1 Abs 1 Z 2 UWG mehr als die Richtlinie
**Art:** Unionsrecht

**Wortlaut:** § 1 Abs 1 Z 2 UWG: „eine unlautere Geschäftspraktik anwendet, die den Erfordernissen der beruflichen Sorgfalt widerspricht und in Bezug auf das jeweilige Produkt geeignet ist, das wirtschaftliche Verhalten des Durchschnittsverbrauchers […] wesentlich zu beeinflussen“ (`NOR40279746`).

**Rechtsprechung:** EuGH C-435/11 (CHS Tour Services), Rn 38: Die Geschäftspraktiken des Anhangs I könnten „ohne eine Beurteilung des Einzelfalls anhand der Bestimmungen der Art. 5 bis 9 der Richtlinie als unlauter gelten“; ebenso EuGH C-515/12 (4finance), Rn 31. Inländisch: OGH 4 Ob 68/18f: Anhangpraktiken „gelten … jedenfalls als unlauter, ohne dass eine weitere Beurteilung nach den allgemeinen Verbotsnormen erforderlich wäre“ (ebenso 4 Ob 121/15w: es „entfällt auch die Prüfung der Spürbarkeit gemäß § 1 Abs 1 UWG“); § 1 Abs 1 Z 2 UWG nennen sie nicht ausdrücklich.

**Modell:** Folgt dem Unionsrecht: Bei einer Ziffer des Anhangs, die auch im Anhang I der Richtlinie steht (Z 1 bis 31 mit allen Buchstabenziffern; EUR-Lex, konsolidierte Fassung vom 27. 9. 2026), verlangt `anspruchZ2W` weder Sorgfaltswidrigkeit noch wesentliche Beeinflussung (`anhang_ohne_relevanzpruefung`). Die Z 31a (Finanzdienstleistungen, Online-Schnittstelle) und die Z 32 (Buchungsplattform) stehen nicht im Anhang I der Richtlinie; für sie gilt der Wortlaut (`anspruchZ2WortlautW`), ob die Lesart auch dort gilt, ist offen. Der Wortlaut allein ergäbe das Ergebnis für die übrigen Ziffern nicht; der Unterschied zeigt sich an der Z 20 ohne Sorgfaltswidrigkeit (`anspruchZ2_anders_als_wortlaut`). Dass der OGH die Anhangpraktiken ohne weitere Prüfung nach den allgemeinen Verbotsnormen als unlauter behandelt, steht in 4 Ob 68/18f (Issue 29, teilweise: die Z 2 nennt der OGH nicht ausdrücklich; die Z 31a und Z 32 bleiben offen). Stütze im Gesetz: § 16 Abs 1 UWG trennt die „nach Z 1 bis 31 des Anhangs“ aggressive oder irreführende Praktik von der „sonst nach § 1 Abs 1 Z 2 … unlauteren“.

## Befunde

* **Schwarze Liste geht vor (`schwarze_liste_geht_vor`):** Trifft eine Ziffer des Anhangs (Z 1 bis 23j
  irreführend, Z 24 bis 31a aggressiv, Z 32), steht die Einordnung fest, was immer die Prüfung nach § 2
  Abs 1 oder § 1a Abs 1 sonst ergäbe. Ob für einen Unterlassungsanspruch bei Anhangpraktiken zusätzlich
  Sorgfaltswidrigkeit und wesentliche Beeinflussung (§ 1 Abs 1 Z 2) verlangt werden, folgt das Modell dem
  Unionsrecht (EuGH C-435/11, C-515/12): bei Anhangpraktiken nein (`anhang_ohne_relevanzpruefung`, siehe
  Spannungen); inländisch: OGH 4 Ob 68/18f, 4 Ob 121/15w (ohne ausdrückliche Nennung der Z 2).
* **Fehlende Fracht-, Liefer- und Zustellkosten (`fehlende_pflichtangabe_irrefuehrend`):** Ein Angebot ohne Fracht- und
  Zustellkosten (§ 2 Abs 6 Z 4) ist, wenn die Angabe dem Verbraucher fehlt und sie ihn zu einer
  Entscheidung veranlasst, irreführend; vollständige Angaben schließen die Auslassung aus
  (`vollstaendig_keine_auslassung`).
* **Anspruch setzt Unlauterkeit voraus (`anspruch_setzt_unlauterkeit_voraus`):** Ohne unlautere
  Geschäftspraktik gibt es im Modell nie einen Unterlassungsanspruch nach § 1 Abs 1.
* **Wesentliche Informationen und berufliche Sorgfalt sind Wertungen (`irrefuehrend_wie_bisher`,
  `unlauter_wie_bisher`, `einordnung_monoton_exakt`, `unterlassungsanspruchW_monoton_exakt_vollstaendig`,
  `einordnung_offen_beispiele`):** Ob über die Pflichtangaben des § 2 Abs 6 hinaus „wesentliche Informationen“ fehlen
  (§ 2 Abs 4 Z 1), und ob eine Praktik der beruflichen Sorgfalt widerspricht (§ 1 Abs 1 Z 2), beurteilt ein Gericht aus
  den Umständen; im Modell sind es Wertungen (`sonstWesentlichesFehlt`, `sorgfaltswidrig`) mit der Voreinstellung offen. Sie
  werden mit den Kleene-Operatoren verknüpft; die Ergebnisse (`unlauterW`, `unterlassungsanspruchW`, `schadenersatzanspruchW`)
  sind Wertungen, die `einordnung` hat den Offen-Ausgang `offen`. Steht aus Tatsachen etwas fest (eine Ziffer des Anhangs,
  eine fehlende Pflichtangabe nach Abs 6, eine unrichtige Angabe, Aggressivität, keine wesentliche Beeinflussung), schlägt das
  Feststehende das Offene (`unlauter_feststehend_schlaegt_offen`, `anhang_ohne_relevanzpruefung`).
* **Der Anhang hat 49 Ziffern (`anhang_anzahl`):** 39 irreführende (Z 1 bis 23j), 9 aggressive
  (Z 24 bis 31a) und die Z 32 (Buchungsplattform, Vereinbarung absolut nichtig).

**Annahmen:** (1) Ob eine Praktik „unlauter“ im Sinn der Generalklausel, „geeignet zu täuschen“,
„Belästigung, Nötigung oder unzulässige Beeinflussung“ ist, geben die Parameter vor; das Modell
rechnet nur die Verknüpfung nach dem Wortlaut. Ob wesentliche Informationen fehlen und ob die berufliche Sorgfalt verletzt
ist, sind Wertungen, die offen bleiben, bis der Aufrufer sie entscheidet. (2) Die Voraussetzung „geeignet, … zu einer
geschäftlichen Entscheidung zu veranlassen“ wird auch für § 2 Abs 4 Z 1 verlangt (der Wortlaut ordnet
sie syntaktisch der Z 2 zu). (3) Ob die schwarze Liste die Voraussetzungen des § 1 Abs 1 Z 2 (berufliche
Sorgfalt, wesentliche Beeinflussung) ersetzt, sagt der Wortlaut nicht. Das Modell folgt der Richtlinie in
der Auslegung des EuGH (Anhangpraktiken gelten „unter allen Umständen“ als unlauter, ohne Beurteilung des
Einzelfalls nach Art 5 bis 9): Bei einer Ziffer des Anhangs, die auch im Anhang I der Richtlinie steht (nicht Z 31a und Z 32),
genügt die Einordnung; bei allen anderen Praktiken bleiben Sorgfaltswidrigkeit und wesentliche Beeinflussung
Parameter. Stütze im inländischen Recht: OGH 4 Ob 68/18f (ohne weitere Beurteilung nach den allgemeinen Verbotsnormen); eine Entscheidung, die § 1 Abs 1 Z 2 ausdrücklich nennt, wurde nicht gefunden.

## Nicht modelliert

* Der Inhalt der einzelnen Ziffern des Anhangs: siehe `UWG.SchwarzeListe` (hier nur ihre Nummer und ihre Zuordnung zu irreführend oder aggressiv).
  § 2 Abs 3 bis 5 und 6a bis 6c rechnet `UWG.Irrefuehrung`, § 2 Abs 7 `UWG.VergleichUndMedien`.
* @nicht-modelliert p1/t1: Redaktionelle Anmerkung des RIS, kein Normtext.
* @nicht-modelliert p1/abs4/satz1: Einleitung der Begriffsbestimmungen, siehe `UWG.Irrefuehrung`.
* @nicht-modelliert p1a/abs2: Gesichtspunkte für die Beurteilung (Ort, Drohung, Notlage, Hindernisse); das Gesetz gewichtet sie nicht.
* @nicht-modelliert p1a/abs4/satz2: Die Nichtigkeit der Vereinbarung zeigt der Ausgang `schwarzeListeBuchungsplattform` an.
* @nicht-modelliert p39/abs1, p39/abs2: Bilder zählen wie Worte, und Kleingedrucktes schützt nicht; das prüft, wer `unrichtigeAngabe` angibt.
* Der Beweis selbst; nur die Verteilung der Beweislast nach § 1 Abs 5 ist ein Parameter.
* Übergangsrecht zur Fassung vom 27. September 2026, siehe `UWG.Irrefuehrung.warenansprueche`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2, 39 UWG samt Anhang (49 Ziffern), OGH RS0121669 | `schwarze_liste_geht_vor` (alle Teile des Anhangs), `fehlende_pflichtangabe_irrefuehrend`, `anspruch_setzt_unlauterkeit_voraus`, `anhang_anzahl`, `unlauter_wie_bisher`, `einordnung_exakt`, `schadenersatzanspruchW_monoton_exakt_vollstaendig` (Sorgfaltswidrigkeit und fehlende Pflichtangaben als Wertungen)

namespace AustrianLawLean.UWG.Geschaeftspraktik

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine ausgewählte Ziffer des Anhangs zum UWG: Nummer und Buchstabenzusatz (0 = keiner, 1 = a, 2 = b,
    …; Z 23j hat die Nummer 23 und den Zusatz 10). -/
structure Ziffer where
  /-- Nummer der Ziffer (Anhang UWG). -/
  nr : Nat
  /-- Buchstabenzusatz (0 = keiner, 1 = a, 2 = b, …). -/
  zusatz : Nat := 0
  deriving DecidableEq, BEq, Repr

/-- Alle Ziffern des Anhangs (Anl. 1 UWG), wie im RIS-Text aufgezählt: Z 1 bis 23j (irreführend), Z 24
    bis 31a (aggressiv) und Z 32. -/
def anhang : List Ziffer :=
  [⟨1, 0⟩, ⟨2, 0⟩, ⟨2, 1⟩, ⟨3, 0⟩, ⟨4, 0⟩, ⟨4, 1⟩, ⟨4, 2⟩, ⟨4, 3⟩, ⟨5, 0⟩, ⟨6, 0⟩, ⟨7, 0⟩, ⟨8, 0⟩,
   ⟨9, 0⟩, ⟨10, 0⟩, ⟨10, 1⟩, ⟨11, 0⟩, ⟨11, 1⟩, ⟨12, 0⟩, ⟨13, 0⟩, ⟨14, 0⟩, ⟨15, 0⟩, ⟨16, 0⟩,
   ⟨17, 0⟩, ⟨18, 0⟩, ⟨19, 0⟩, ⟨20, 0⟩, ⟨21, 0⟩, ⟨22, 0⟩, ⟨23, 0⟩, ⟨23, 1⟩, ⟨23, 2⟩, ⟨23, 3⟩,
   ⟨23, 4⟩, ⟨23, 5⟩, ⟨23, 6⟩, ⟨23, 7⟩, ⟨23, 8⟩, ⟨23, 9⟩, ⟨23, 10⟩,
   ⟨24, 0⟩, ⟨25, 0⟩, ⟨26, 0⟩, ⟨27, 0⟩, ⟨28, 0⟩, ⟨29, 0⟩, ⟨30, 0⟩, ⟨31, 0⟩, ⟨31, 1⟩, ⟨32, 0⟩]

/-- Zu welchem Teil des Anhangs eine Ziffer gehört. -/
inductive AnhangArt where
  /-- Z 1 bis 23j: „Jedenfalls als irreführend“ (§ 2 Abs 2). -/
  | irrefuehrend
  /-- Z 24 bis 31a: „Jedenfalls als aggressiv“ (§ 1a Abs 3). -/
  | aggressiv
  /-- Z 32: „Jedenfalls als aggressiv“, Vereinbarungen absolut nichtig (§ 1a Abs 4). -/
  | aggressivUndNichtig
  deriving DecidableEq, Repr

/-- Teil des Anhangs (§ 2 Abs 2, § 1a Abs 3 und 4). `none`, wenn es die Ziffer im Anhang nicht gibt. -/
def anhangArt (z : Ziffer) : Option AnhangArt :=
  if !anhang.contains z then none
  else if z.nr ≤ 23 then some .irrefuehrend
  else if z.nr ≤ 31 then some .aggressiv
  else some .aggressivUndNichtig

/-- § 1 Abs 2: Wer ist der Maßstab? -/
inductive Massstab where
  /-- Durchschnittsverbraucher (§ 1 Abs 2 Satz 1 gilt nicht). -/
  | durchschnittsverbraucher
  /-- Das durchschnittliche Mitglied der Gruppe, an die sich die Praktik wendet (§ 1 Abs 2 Satz 1). -/
  | durchschnittlichesGruppenmitglied
  /-- Das durchschnittliche Mitglied der eindeutig identifizierbaren, besonders schutzbedürftigen
      Gruppe (§ 1 Abs 2 Satz 2). -/
  | schutzbeduerftigeGruppe
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Satz 1 und 2: Maßstab der Beurteilung. Die Gruppeneigenschaften sind Parameter.
    Die Voraussetzungen des Satzes 2 (vorhersehbar, nur eine eindeutig identifizierbare Gruppe, besonders
    schutzbedürftig) gibt der Aufrufer als Parameter vor.
    * @key p1/abs2/satz1-2 -/
def massstab (wendetSichAnGruppe vorhersehbarSchutzbeduerftigeGruppe : Bool) : Massstab :=
  if vorhersehbarSchutzbeduerftigeGruppe then .schutzbeduerftigeGruppe
  else if wendetSichAnGruppe then .durchschnittlichesGruppenmitglied
  else .durchschnittsverbraucher

/-- Die wesentlichen Informationen bei einer Aufforderung zum Kauf, § 2 Abs 6 Z 1 bis 7. -/
inductive Info where
  /-- Z 1: wesentliche Merkmale des Produkts. -/
  | merkmale
  /-- Z 2: Name und geographische Anschrift des Unternehmens. -/
  | anbieter
  /-- Z 3: Preis einschließlich aller Steuern und Abgaben (oder Art der Berechnung). -/
  | preis
  /-- Z 4: Fracht-, Liefer- und Zustellkosten (oder dass sie anfallen können). -/
  | zusatzkosten
  /-- Z 5: Zahlungs-, Liefer- und Leistungsbedingungen, falls sie von der beruflichen Sorgfalt
      abweichen. -/
  | bedingungen
  /-- Z 6: Bestehen eines Rücktritts- oder Widerrufsrechts. -/
  | ruecktrittsrecht
  /-- Z 7: Auf Online-Marktplätzen: ob der Dritte Unternehmer ist. -/
  | marktplatz
  deriving DecidableEq, BEq, Repr

/-- Alle Informationen des § 2 Abs 6. -/
def alleInfos : List Info :=
  [.merkmale, .anbieter, .preis, .zusatzkosten, .bedingungen, .ruecktrittsrecht, .marktplatz]

/-- Eine Geschäftspraktik mit den Parametern, die das Gesetz in unbestimmten Rechtsbegriffen fasst. -/
structure Praktik where
  /-- Ziffer des Anhangs, die die Praktik erfüllt (sofern eine; Parameter). -/
  anhangZiffer : Option Ziffer := none
  /-- § 2 Abs 1: enthält unrichtige Angaben (§ 39). -/
  unrichtigeAngabe : Bool := false
  /-- § 2 Abs 1: sonst geeignet, über einen der Punkte Z 1 bis 7 zu täuschen (Parameter). -/
  taeuscht : Bool := false
  /-- § 2 Abs 1 und 4, § 1a Abs 1: veranlasst zu einer geschäftlichen Entscheidung, die der Markt-
      teilnehmer andernfalls nicht getroffen hätte (Parameter). -/
  veranlasstEntscheidung : Bool := false
  /-- § 2 Abs 6: Aufforderung an Verbraucher zum Kauf. -/
  aufforderungZumKauf : Bool := false
  /-- Welche Informationen des § 2 Abs 6 gegeben werden. -/
  angegeben : List Info := []
  /-- Welche Informationen sich unmittelbar aus den Umständen ergeben oder nicht einschlägig sind
      (§ 2 Abs 6 „sofern … nicht unmittelbar aus den Umständen“, „gegebenenfalls“; Parameter). -/
  entbehrlich : List Info := []
  /-- § 2 Abs 4 Z 1, soweit nicht von Abs 6 erfasst: sonst werden wesentliche Informationen
      vorenthalten. Eine Wertung (was „wesentlich“ ist, bestimmt der Einzelfall); Voreinstellung offen. -/
  sonstWesentlichesFehlt : Wertung := .offen
  /-- § 1a Abs 1: geeignet, die Entscheidungsfreiheit durch Belästigung, Nötigung oder unzulässige
      Beeinflussung wesentlich zu beeinträchtigen (Parameter). -/
  beeintraechtigtFreiheit : Bool := false
  /-- § 1 Abs 1 Z 1: sonstige unlautere Handlung oder Praktik (Parameter, Generalklausel). -/
  sonstUnlauter : Bool := false
  /-- § 1 Abs 1 Z 1: geeignet, den Wettbewerb zum Nachteil von Unternehmen nicht nur unerheblich zu
      beeinflussen (Parameter). -/
  beeintraechtigtWettbewerb : Bool := false
  /-- § 1 Abs 1 Z 2: widerspricht den Erfordernissen der beruflichen Sorgfalt. Eine Wertung (der Maßstab ist
      unbestimmt); Voreinstellung offen. -/
  sorgfaltswidrig : Wertung := .offen
  /-- § 1 Abs 1 Z 2: geeignet, das wirtschaftliche Verhalten des Durchschnittsverbrauchers wesentlich
      zu beeinflussen (Parameter). -/
  beeinflusstVerbraucher : Bool := false
  deriving DecidableEq, Repr

/-- § 2 Abs 6: die Informationen, die bei einer Aufforderung zum Kauf fehlen (weder angegeben noch
    entbehrlich). Ohne Aufforderung zum Kauf: keine.
    * @key p2/abs6 -/
def fehlendeInfos (p : Praktik) : List Info :=
  if p.aufforderungZumKauf then
    alleInfos.filter fun i => !(p.angegeben.contains i) && !(p.entbehrlich.contains i)
  else []

/-- § 2 Abs 4: wesentliche Informationen werden vorenthalten (§ 2 Abs 6 oder sonst), mit `w` anstelle der Wertung
    `sonstWesentlichesFehlt`. Die Auslassung nach Abs 6 ist eine Tatsache, das sonstige Fehlen wesentlicher Informationen eine
    Wertung (Kleene-`oder`): Fehlt nach Abs 6 etwas, steht das Ergebnis fest. -/
def informationenVorenthaltenG (p : Praktik) (w : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (!(fehlendeInfos p).isEmpty)) w

/-- § 2: irreführend im Sinn von Abs 1 (unrichtige oder täuschende Angabe, die zu einer Entscheidung
    veranlasst) oder Abs 4 (wesentliche Informationen vorenthalten, die zu einer Entscheidung
    veranlassen), mit `w` anstelle der Wertung `sonstWesentlichesFehlt`. Der Anhang (Abs 2) steht in `einordnung` davor.
    * @key p2/abs1 -/
def irrefuehrendG (p : Praktik) (w : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool p.veranlasstEntscheidung)
    (Wertung.oder (Wertung.ofBool (p.unrichtigeAngabe || p.taeuscht))
      (informationenVorenthaltenG p w))

/-- § 2: irreführend im Sinn von Abs 1 oder 4 (`irrefuehrendG` mit der Wertung der Praktik). `offen`, wenn es an
    `sonstWesentlichesFehlt` hängt. -/
def irrefuehrendNachAbs1Oder4W (p : Praktik) : Wertung := irrefuehrendG p p.sonstWesentlichesFehlt

/-- § 1a Abs 1: aggressiv.
    * @key p1a/abs1 -/
def aggressivNachAbs1 (p : Praktik) : Bool :=
  p.beeintraechtigtFreiheit && p.veranlasstEntscheidung

/-- Einordnung einer Geschäftspraktik. „Tatbestand nicht erfüllt“ heißt nicht „zulässig“. -/
inductive Einordnung where
  /-- Anhang Z 1 bis 23j: jedenfalls irreführend (§ 2 Abs 2). -/
  | schwarzeListeIrrefuehrend
  /-- Anhang Z 24 bis 31a: jedenfalls aggressiv (§ 1a Abs 3). -/
  | schwarzeListeAggressiv
  /-- Anhang Z 32: jedenfalls aggressiv, Vereinbarung absolut nichtig (§ 1a Abs 4). -/
  | schwarzeListeBuchungsplattform
  /-- Irreführend nach § 2 Abs 1 oder 4. -/
  | irrefuehrend
  /-- Aggressiv nach § 1a Abs 1. -/
  | aggressiv
  /-- Nur sonstige unlautere Praktik oder Handlung (§ 1 Abs 1, Parameter). -/
  | sonstUnlauter
  /-- Weder Anhang noch § 2 noch § 1a noch Generalklausel erfüllt: nicht „erlaubt“, sondern: diese
      Tatbestände greifen nicht. -/
  | keinTatbestandErfuellt
  /-- Ob die Praktik irreführend ist, hängt an der offenen Wertung `sonstWesentlichesFehlt`, und die übrigen Prüfungsschritte
      ergäben je nach Entscheidung etwas anderes: Die Einordnung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Einordnung nach §§ 1, 1a, 2 samt Anhang, mit `w` anstelle der Wertung `sonstWesentlichesFehlt`: zuerst der Anhang (§ 2 Abs 2,
    § 1a Abs 3 und 4), dann § 2 Abs 1 und 4, dann § 1a Abs 1, dann die Generalklausel.
    * @key p1/abs3
    * @key p1a/abs3
    * @key p1a/abs4/satz1
    * @key p2/abs2 -/
def einordnungG (p : Praktik) (w : Wertung) : Einordnung :=
  match p.anhangZiffer.bind anhangArt with
  | some .irrefuehrend => .schwarzeListeIrrefuehrend
  | some .aggressiv => .schwarzeListeAggressiv
  | some .aggressivUndNichtig => .schwarzeListeBuchungsplattform
  | none =>
    match irrefuehrendG p w with
    | .ja => .irrefuehrend
    | .offen => .offen
    | .nein =>
      if aggressivNachAbs1 p then .aggressiv
      else if p.sonstUnlauter then .sonstUnlauter
      else .keinTatbestandErfuellt

/-- Einordnung nach §§ 1, 1a, 2 samt Anhang. `offen`, wenn die Wertung `sonstWesentlichesFehlt` sie bestimmt. -/
def einordnung (p : Praktik) : Einordnung := einordnungG p p.sonstWesentlichesFehlt

/-- § 1 Abs 1: unlautere Geschäftspraktik oder sonstige unlautere Handlung, mit `w` anstelle der Wertung `sonstWesentlichesFehlt`.
    Eine Praktik des Anhangs ist unlauter; sonst ist sie es, wenn sie aggressiv oder sonst unlauter ist (Tatsachen) oder irreführend
    (Wertung, Kleene-`oder`): Steht eine Tatsache fest, ist das Ergebnis `ja`, auch wenn die Irreführung offen ist. -/
def unlauterG (p : Praktik) (w : Wertung) : Wertung :=
  match p.anhangZiffer.bind anhangArt with
  | some _ => .ja
  | none => Wertung.oder (Wertung.ofBool (aggressivNachAbs1 p || p.sonstUnlauter)) (irrefuehrendG p w)

/-- § 1 Abs 1: unlautere Geschäftspraktik oder sonstige unlautere Handlung (`unlauterG` mit der Wertung der Praktik). -/
def unlauterW (p : Praktik) : Wertung := unlauterG p p.sonstWesentlichesFehlt

/-- § 1 Abs 1 Z 1: Anspruch wegen Beeinträchtigung des Wettbewerbs.
    * @key p1/abs1/z1 -/
def anspruchZ1W (p : Praktik) : Wertung := Wertung.und (unlauterW p) (Wertung.ofBool p.beeintraechtigtWettbewerb)

/-- § 1 Abs 1 Z 2 nach dem Wortlaut allein: Anspruch wegen Verstoßes gegen die berufliche Sorgfalt und
    wesentlicher Beeinflussung des Durchschnittsverbrauchers, stets mit beiden Voraussetzungen. -/
def anspruchZ2WortlautW (p : Praktik) : Wertung :=
  Wertung.und (Wertung.und (unlauterW p) p.sorgfaltswidrig) (Wertung.ofBool p.beeinflusstVerbraucher)

/-- Die Ziffer des Anhangs steht auch im Anhang I der Richtlinie 2005/29/EG (Art 5 Abs 5; Fassung 27. 9. 2026,
    EUR-Lex 02005L0029-20260927): irreführend oder aggressiv, ohne die Z 31a (Finanzdienstleistungen,
    Online-Schnittstelle) und die Z 32 (Buchungsplattform), die nicht im Anhang I der Richtlinie stehen. -/
def richtlinienZiffer (z : Ziffer) : Bool :=
  (anhangArt z == some .irrefuehrend || anhangArt z == some .aggressiv) && z != ⟨31, 1⟩

/-- Die Praktik erfüllt eine Ziffer des Anhangs, die auch im Anhang I der Richtlinie 2005/29/EG steht. -/
def istAnhangPraktik (p : Praktik) : Bool :=
  match p.anhangZiffer with
  | some z => richtlinienZiffer z
  | none => false

/-- § 1 Abs 1 Z 2 in der Lesart des Unionsrechts (EuGH C-435/11 Rn 38, C-515/12 Rn 31, siehe
    Spannungen): Eine Praktik des Anhangs ist ohne Prüfung nach Art 5 bis 9 der Richtlinie unlauter, also
    auch ohne Sorgfaltswidrigkeit und wesentliche Beeinflussung; sonst gilt der Wortlaut. Die Sorgfaltswidrigkeit ist eine
    Wertung (Kleene), die Beeinflussung eine Tatsache: Ohne wesentliche Beeinflussung steht fest, dass die Z 2 ausscheidet.
    * @key p1/abs1/z2 -/
def anspruchZ2W (p : Praktik) : Wertung :=
  Wertung.und (unlauterW p)
    (Wertung.oder (Wertung.ofBool (istAnhangPraktik p)) (Wertung.und (Wertung.ofBool p.beeinflusstVerbraucher) p.sorgfaltswidrig))

/-- § 1 Abs 1: Anspruch auf Unterlassung (Z 1 oder Z 2).
    * @key p1/abs1/satz1 -/
def unterlassungsanspruchW (p : Praktik) : Wertung := Wertung.oder (anspruchZ1W p) (anspruchZ2W p)

/-- § 1 Abs 1: Schadenersatz im Sinne des § 16 nur „bei Verschulden“.
    * @key p1/abs1/s1 -/
def schadenersatzanspruchW (p : Praktik) (verschulden : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool verschulden) (unterlassungsanspruchW p)

/-- § 1 Abs 5: Der Unternehmer muss die Richtigkeit seiner Tatsachenbehauptungen beweisen, wenn das
    Verlangen im Einzelfall angemessen erscheint (Parameter `angemessen`).
    * @key p1/abs5 -/
def unternehmerBeweistRichtigkeit (angemessen : Bool) : Bool := angemessen

/-- Der Anhang hat 49 Ziffern: 39 irreführende, 9 aggressive und die Z 32. -/
theorem anhang_anzahl :
    anhang.length = 49 ∧
    (anhang.filter fun z => anhangArt z == some .irrefuehrend).length = 39 ∧
    (anhang.filter fun z => anhangArt z == some .aggressiv).length = 9 ∧
    (anhang.filter fun z => anhangArt z == some .aggressivUndNichtig).length = 1 := by
  decide

/-- Eine Ziffer, die es nicht gibt (Z 33, Z 4d), ist kein Teil des Anhangs. -/
theorem keine_ziffer_ausserhalb : anhangArt ⟨33, 0⟩ = none ∧ anhangArt ⟨4, 4⟩ = none := by
  decide

/-- Befund: Ist eine Ziffer des Anhangs erfüllt, steht die Einordnung fest, unabhängig von den
    übrigen Parametern (schwarze Liste geht vor): Z 1 bis 23j irreführend, Z 24 bis 31a aggressiv, Z 32
    jedenfalls aggressiv und nichtig. -/
theorem schwarze_liste_geht_vor (p : Praktik) (z : Ziffer) (h : p.anhangZiffer = some z) :
    (anhangArt z = some .irrefuehrend → einordnung p = .schwarzeListeIrrefuehrend) ∧
    (anhangArt z = some .aggressiv → einordnung p = .schwarzeListeAggressiv) ∧
    (anhangArt z = some .aggressivUndNichtig → einordnung p = .schwarzeListeBuchungsplattform) := by
  refine ⟨fun hz => ?_, fun hz => ?_, fun hz => ?_⟩ <;> simp [einordnung, einordnungG, h, hz]

/-- Befund: Ohne unlautere Geschäftspraktik gibt es keinen Unterlassungsanspruch nach § 1 Abs 1: Steht der Anspruch fest (`ja`),
    steht die Unlauterkeit fest. -/
theorem anspruch_setzt_unlauterkeit_voraus (p : Praktik) (h : unterlassungsanspruchW p = .ja) :
    unlauterW p = .ja := by
  unfold unterlassungsanspruchW anspruchZ1W anspruchZ2W at h
  revert h
  generalize unlauterW p = u
  generalize p.sorgfaltswidrig = s
  cases u <;> cases s <;> cases p.beeintraechtigtWettbewerb <;> cases istAnhangPraktik p <;> cases p.beeinflusstVerbraucher <;>
    simp_all [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Befund: Bei einer Ziffer des Anhangs, die auch im Anhang I der Richtlinie steht (nicht Z 31a und Z 32),
    braucht der Anspruch nach Z 2 keine Sorgfaltswidrigkeit und keine wesentliche Beeinflussung (Unionsrecht, siehe Spannungen):
    er steht fest, auch bei offener Sorgfaltswidrigkeit. -/
theorem anhang_ohne_relevanzpruefung (p : Praktik) (h : istAnhangPraktik p = true) :
    anspruchZ2W p = .ja := by
  have hu : unlauterW p = .ja := by
    cases hp : p.anhangZiffer with
    | none => simp [istAnhangPraktik, hp] at h
    | some z =>
      simp only [istAnhangPraktik, hp, richtlinienZiffer, Bool.and_eq_true, Bool.or_eq_true] at h
      unfold unlauterW unlauterG
      rw [hp]
      cases ha : anhangArt z with
      | none => simp [ha] at h
      | some a => cases a <;> simp [ha] at h ⊢
  simp [anspruchZ2W, hu, h, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Befund: Der Wortlaut allein und die Lesart des Unionsrechts gehen bei der Z 20 ohne Sorgfaltswidrigkeit
    und ohne wesentliche Beeinflussung auseinander (Spannung). Ohne wesentliche Beeinflussung steht fest, dass der Wortlaut
    keinen Anspruch gibt, auch bei offener Sorgfaltswidrigkeit. Mit sonstiger Unlauterkeit und wesentlicher Beeinflussung hängt
    der Wortlaut allein an der Sorgfaltswidrigkeit: `ja`, `nein` oder (ohne Angabe) `offen`. -/
theorem anspruchZ2_anders_als_wortlaut :
    anspruchZ2WortlautW { anhangZiffer := some ⟨20, 0⟩ } = .nein ∧
    anspruchZ2W { anhangZiffer := some ⟨20, 0⟩ } = .ja ∧
    anspruchZ2W { sonstUnlauter := true } = .nein ∧
    anspruchZ2W { sonstUnlauter := true, sorgfaltswidrig := .ja, beeinflusstVerbraucher := true } = .ja ∧
    anspruchZ2W { anhangZiffer := some ⟨31, 1⟩ } = .nein ∧
    anspruchZ2W { anhangZiffer := some ⟨32, 0⟩ } = .nein ∧
    anspruchZ2WortlautW { sonstUnlauter := true, sorgfaltswidrig := .ja, beeinflusstVerbraucher := true } = .ja ∧
    anspruchZ2WortlautW { sonstUnlauter := true, sorgfaltswidrig := .nein, beeinflusstVerbraucher := true } = .nein ∧
    anspruchZ2WortlautW { sonstUnlauter := true, beeinflusstVerbraucher := true } = .offen := by
  decide

/-- Befund: Ohne Anspruch kein Schadenersatz: Schadenersatz setzt den Unterlassungsanspruch voraus. -/
theorem schadenersatz_setzt_unterlassung_voraus (p : Praktik) (v : Bool)
    (h : schadenersatzanspruchW p v = .ja) : unterlassungsanspruchW p = .ja := by
  unfold schadenersatzanspruchW at h
  revert h
  generalize unterlassungsanspruchW p = u
  cases v <;> cases u <;> simp [Wertung.und, Wertung.ofBool]

/-- Befund: Werden alle Informationen des § 2 Abs 6 angegeben, fehlt keine. -/
theorem vollstaendig_keine_auslassung (p : Praktik) (h : p.angegeben = alleInfos) :
    fehlendeInfos p = [] := by
  unfold fehlendeInfos
  split
  · rw [h]
    have hall : ∀ a ∈ alleInfos, alleInfos.contains a = true := by decide
    rw [List.filter_eq_nil_iff]
    intro a ha
    simp [hall a ha]
  · rfl

/-- Befund: Ohne Aufforderung zum Kauf gibt es keine Informationspflicht nach § 2 Abs 6. -/
theorem ohne_kaufaufforderung_nichts_fehlt (p : Praktik) (h : p.aufforderungZumKauf = false) :
    fehlendeInfos p = [] := by
  simp [fehlendeInfos, h]

/-- Eine Anzeige mit Kaufaufforderung, Preis und Anschrift, aber ohne Versandkosten. -/
def anzeigeOhneVersandkosten : Praktik :=
  { aufforderungZumKauf := true
    angegeben := [.merkmale, .anbieter, .preis, .bedingungen, .ruecktrittsrecht]
    entbehrlich := [.marktplatz]
    veranlasstEntscheidung := true }

/-- Befund: Fehlen bei einer Aufforderung zum Kauf die Fracht-, Liefer- und Zustellkosten (§ 2 Abs 6
    Z 4) und veranlasst das zu einer Entscheidung, ist die Praktik irreführend (Abs 4); mit
    Sorgfaltswidrigkeit und wesentlicher Beeinflussung auch ein Unterlassungsanspruch nach Z 2. -/
theorem fehlende_pflichtangabe_irrefuehrend :
    fehlendeInfos anzeigeOhneVersandkosten = [.zusatzkosten] ∧
    einordnung anzeigeOhneVersandkosten = .irrefuehrend ∧
    unterlassungsanspruchW anzeigeOhneVersandkosten = .nein ∧
    unterlassungsanspruchW
      { anzeigeOhneVersandkosten with sorgfaltswidrig := .ja, beeinflusstVerbraucher := true }
      = .ja := by
  decide

/-- Beispiele für jeden Ausgang der Einordnung (Nicht-Leerheit). -/
example :
    einordnung { anhangZiffer := some ⟨20, 0⟩ } = .schwarzeListeIrrefuehrend ∧
    einordnung { anhangZiffer := some ⟨29, 0⟩ } = .schwarzeListeAggressiv ∧
    einordnung { anhangZiffer := some ⟨32, 0⟩ } = .schwarzeListeBuchungsplattform ∧
    einordnung { unrichtigeAngabe := true, veranlasstEntscheidung := true } = .irrefuehrend ∧
    einordnung { beeintraechtigtFreiheit := true, veranlasstEntscheidung := true, sonstWesentlichesFehlt := .nein } = .aggressiv ∧
    einordnung { sonstUnlauter := true } = .sonstUnlauter ∧
    einordnung {} = .keinTatbestandErfuellt ∧
    einordnung { anhangZiffer := some ⟨99, 0⟩ } = .keinTatbestandErfuellt := by
  decide

/-- Beispiele für den Maßstab (§ 1 Abs 2) und die Beweislast (§ 1 Abs 5). -/
example :
    massstab false false = .durchschnittsverbraucher ∧
    massstab true false = .durchschnittlichesGruppenmitglied ∧
    massstab true true = .schutzbeduerftigeGruppe ∧
    unternehmerBeweistRichtigkeit true = true ∧ unternehmerBeweistRichtigkeit false = false := by
  decide

/-! ## Offene Wertungen: wesentliche Informationen und berufliche Sorgfalt -/

/-- **Satz (Verhalten wie bisher, Irreführung):** Ist die Wertung `sonstWesentlichesFehlt` entschieden, rechnet
    `irrefuehrendNachAbs1Oder4W` wie die frühere Bool-Fassung (`ja` als `true`). -/
theorem irrefuehrend_wie_bisher (p : Praktik) (h : p.sonstWesentlichesFehlt ≠ .offen) :
    irrefuehrendNachAbs1Oder4W p =
      Wertung.ofBool (p.veranlasstEntscheidung &&
        (p.unrichtigeAngabe || p.taeuscht || (!(fehlendeInfos p).isEmpty || decide (p.sonstWesentlichesFehlt = .ja)))) := by
  unfold irrefuehrendNachAbs1Oder4W irrefuehrendG informationenVorenthaltenG
  revert h
  generalize p.sonstWesentlichesFehlt = w
  cases w <;> cases p.veranlasstEntscheidung <;> cases p.unrichtigeAngabe <;> cases p.taeuscht <;>
    cases (fehlendeInfos p).isEmpty <;> simp [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (Verhalten wie bisher, Unlauterkeit):** Ist die Wertung entschieden, ist `unlauterW` der frühere Wahrheitswert
    „Anhang erfüllt oder aggressiv oder sonst unlauter oder irreführend“ (`einordnung ≠ keinTatbestandErfuellt`). -/
theorem unlauter_wie_bisher (p : Praktik) (h : p.sonstWesentlichesFehlt ≠ .offen) :
    unlauterW p =
      Wertung.ofBool ((p.anhangZiffer.bind anhangArt).isSome || aggressivNachAbs1 p || p.sonstUnlauter ||
        (p.veranlasstEntscheidung &&
          (p.unrichtigeAngabe || p.taeuscht || (!(fehlendeInfos p).isEmpty || decide (p.sonstWesentlichesFehlt = .ja))))) := by
  have h1 := irrefuehrend_wie_bisher p h
  unfold unlauterW unlauterG
  unfold irrefuehrendNachAbs1Oder4W at h1
  rw [h1]
  generalize (p.veranlasstEntscheidung &&
    (p.unrichtigeAngabe || p.taeuscht || (!(fehlendeInfos p).isEmpty || decide (p.sonstWesentlichesFehlt = .ja)))) = b
  cases (p.anhangZiffer.bind anhangArt) <;> cases aggressivNachAbs1 p <;> cases p.sonstUnlauter <;> cases b <;>
    simp [Wertung.oder, Wertung.ofBool]

/-- **Satz (Verhalten wie bisher, Einordnung):** Ist die Wertung entschieden, ist die Einordnung die frühere: Anhang zuerst,
    dann irreführend, dann aggressiv, dann sonst unlauter, sonst kein Tatbestand. -/
theorem einordnung_wie_bisher (p : Praktik) (h : p.sonstWesentlichesFehlt ≠ .offen) :
    einordnung p =
      match p.anhangZiffer.bind anhangArt with
      | some .irrefuehrend => .schwarzeListeIrrefuehrend
      | some .aggressiv => .schwarzeListeAggressiv
      | some .aggressivUndNichtig => .schwarzeListeBuchungsplattform
      | none =>
        if p.veranlasstEntscheidung &&
            (p.unrichtigeAngabe || p.taeuscht || (!(fehlendeInfos p).isEmpty || decide (p.sonstWesentlichesFehlt = .ja)))
        then .irrefuehrend
        else if aggressivNachAbs1 p then .aggressiv
        else if p.sonstUnlauter then .sonstUnlauter
        else .keinTatbestandErfuellt := by
  have h1 := irrefuehrend_wie_bisher p h
  unfold einordnung einordnungG
  unfold irrefuehrendNachAbs1Oder4W at h1
  cases (p.anhangZiffer.bind anhangArt) with
  | some a => cases a <;> rfl
  | none =>
    simp only [h1]
    cases (p.veranlasstEntscheidung &&
      (p.unrichtigeAngabe || p.taeuscht || (!(fehlendeInfos p).isEmpty || decide (p.sonstWesentlichesFehlt = .ja)))) <;> rfl

/-- **Satz (Verhalten wie bisher, Unterlassungsanspruch):** Sind beide Wertungen entschieden, ist `unterlassungsanspruchW` der
    frühere Wahrheitswert: unlauter, und (wettbewerbsbeeinträchtigend oder (Anhangpraktik oder (sorgfaltswidrig und wesentlich
    beeinflussend))). -/
theorem unterlassungsanspruch_wie_bisher (p : Praktik) (h1 : p.sonstWesentlichesFehlt ≠ .offen)
    (h2 : p.sorgfaltswidrig ≠ .offen) :
    unterlassungsanspruchW p =
      Wertung.ofBool
        (let unl := (p.anhangZiffer.bind anhangArt).isSome || aggressivNachAbs1 p || p.sonstUnlauter ||
          (p.veranlasstEntscheidung &&
            (p.unrichtigeAngabe || p.taeuscht || (!(fehlendeInfos p).isEmpty || decide (p.sonstWesentlichesFehlt = .ja))))
         (unl && p.beeintraechtigtWettbewerb) ||
          (unl && (istAnhangPraktik p || (decide (p.sorgfaltswidrig = .ja) && p.beeinflusstVerbraucher)))) := by
  unfold unterlassungsanspruchW anspruchZ1W anspruchZ2W
  rw [unlauter_wie_bisher p h1]
  revert h2
  generalize p.sorgfaltswidrig = s
  generalize ((p.anhangZiffer.bind anhangArt).isSome || aggressivNachAbs1 p || p.sonstUnlauter ||
    (p.veranlasstEntscheidung &&
      (p.unrichtigeAngabe || p.taeuscht || (!(fehlendeInfos p).isEmpty || decide (p.sonstWesentlichesFehlt = .ja))))) = u
  cases s <;> cases u <;> cases p.beeintraechtigtWettbewerb <;> cases istAnhangPraktik p <;> cases p.beeinflusstVerbraucher <;>
    simp [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (feststehend schlägt offen):** Steht eine Tatsache fest, die die Unlauterkeit begründet (Anhang, aggressiv oder sonst
    unlauter) oder die Irreführung nach Abs 6 oder Abs 1 (unrichtige oder täuschende Angabe, die veranlasst), ist die
    Praktik unlauter, auch wenn `sonstWesentlichesFehlt` offen ist. Ohne Entscheidung veranlasst oder ohne weitere Auslassung
    ist sie nicht irreführend; offen ist das Ergebnis nur, wenn die Auslassung allein die Entscheidung trägt. -/
theorem unlauter_feststehend_schlaegt_offen (p : Praktik)
    (h : (p.anhangZiffer.bind anhangArt).isSome = true ∨ aggressivNachAbs1 p = true ∨ p.sonstUnlauter = true ∨
      (p.veranlasstEntscheidung = true ∧ (p.unrichtigeAngabe = true ∨ p.taeuscht = true ∨ (fehlendeInfos p).isEmpty = false))) :
    unlauterW p = .ja := by
  have hsome : (p.anhangZiffer.bind anhangArt).isSome = true → unlauterW p = .ja := by
    intro h
    unfold unlauterW unlauterG
    cases hh : p.anhangZiffer.bind anhangArt <;> simp_all
  have hc : (aggressivNachAbs1 p || p.sonstUnlauter) = true → unlauterW p = .ja := by
    intro h
    unfold unlauterW unlauterG
    cases hh : p.anhangZiffer.bind anhangArt <;> simp [h, Wertung.oder, Wertung.ofBool]
  rcases h with h | h | h | ⟨hv, h⟩
  · exact hsome h
  · exact hc (by simp [h])
  · exact hc (by simp [h])
  · have hi : irrefuehrendG p p.sonstWesentlichesFehlt = .ja := by
      unfold irrefuehrendG informationenVorenthaltenG
      rcases h with h | h | h
      · simp [hv, h, Wertung.und, Wertung.oder, Wertung.ofBool]
      · simp [hv, h, Wertung.und, Wertung.oder, Wertung.ofBool]
      · simp only [hv, h, Wertung.ofBool, Bool.not_false]
        generalize (p.unrichtigeAngabe || p.taeuscht) = c
        cases c <;> rfl
    unfold unlauterW unlauterG
    rw [hi]
    cases hh : p.anhangZiffer.bind anhangArt
    · generalize (aggressivNachAbs1 p || p.sonstUnlauter) = c
      cases c <;> rfl
    · rfl

/-- Die Praktik als Eingabe: `p'` verfeinert `p`, wenn es sich nur in den beiden Wertungen unterscheidet und diese verfeinert;
    entschieden heißt: keine der beiden Wertungen ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Praktik :=
  ⟨fun p p' => ∃ a b, p' = { p with sonstWesentlichesFehlt := a, sorgfaltswidrig := b } ∧
      Wertung.Verfeinert p.sonstWesentlichesFehlt a ∧ Wertung.Verfeinert p.sorgfaltswidrig b,
   fun p => p.sonstWesentlichesFehlt ≠ .offen ∧ p.sorgfaltswidrig ≠ .offen⟩

/-- Die Einordnung als flacher Ergebnistyp mit dem Offen-Ausgang `Einordnung.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Einordnung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Einordnung.offen

/-- Hilfssatz: Eine entschiedene Praktik wird von keiner Verfeinerung geändert. -/
theorem praktik_entschieden_stabil (p p' : Praktik)
    (hp : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden p)
    (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert p p') : p' = p := by
  obtain ⟨a, b, rfl, ha, hb⟩ := h
  rw [← Wertung.gleich_wenn_bestimmt ha hp.1, ← Wertung.gleich_wenn_bestimmt hb hp.2]

/-- Hilfssatz: `irrefuehrendG` ist exakt und monoton in der Wertung (Kombinatoren `Exakt.ofBool_und`, `Exakt.ofBool_oder`). -/
theorem irrefuehrendG_monoton_exakt (p : Praktik) :
    (∀ w w' : Wertung, Wertung.Verfeinert w w' → Wertung.Verfeinert (irrefuehrendG p w) (irrefuehrendG p w')) ∧
    Grundlagen.WertungSchnittstelle.Exakt (irrefuehrendG p) :=
  ⟨fun _ _ h => Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono (Wertung.verfeinert_refl _)
      (Wertung.oder_mono (Wertung.verfeinert_refl _) h)),
   Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _
      (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _ Grundlagen.WertungSchnittstelle.exakt_wertung))⟩

/-- Hilfssatz: `unlauterG` ist exakt und monoton in der Wertung. Bei einer Ziffer des Anhangs ist es die Konstante `ja`
    (nie offen, also trivial exakt). -/
private theorem unlauterG_monoton_exakt (p : Praktik) :
    (∀ w w' : Wertung, Wertung.Verfeinert w w' → Wertung.Verfeinert (unlauterG p w) (unlauterG p w')) ∧
    Grundlagen.WertungSchnittstelle.Exakt (unlauterG p) := by
  obtain ⟨hm, he⟩ := irrefuehrendG_monoton_exakt p
  unfold unlauterG
  cases p.anhangZiffer.bind anhangArt with
  | some _ =>
    exact ⟨fun _ _ _ => Wertung.verfeinert_refl _, fun w ho => (ho (show Wertung.ja ≠ Wertung.offen by decide)).elim⟩
  | none =>
    exact ⟨fun w w' h => Wertung.oder_mono (Wertung.verfeinert_refl _) (hm w w' h),
      Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _ he⟩

/-- **Satz (Monotonie und Exaktheit, `einordnung`, Schnittstelle):** Entscheidet man die Wertung `sonstWesentlichesFehlt`, verfeinert
    sich die Einordnung: `offen` darf sich entscheiden, Entschiedenes bleibt. Und sie ist genau dann offen, wenn zwei
    Verfeinerungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). Aus
    `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`; die Sorgfaltswidrigkeit geht in die Einordnung nicht ein. -/
theorem einordnung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton einordnung ∧ Grundlagen.WertungSchnittstelle.Exakt einordnung := by
  let g : Praktik → Wertung → Wertung := fun p w =>
    match p.anhangZiffer.bind anhangArt with
    | some _ => .ja
    | none => irrefuehrendG p w
  have hgm : ∀ p, Grundlagen.WertungSchnittstelle.Monoton (g p) := by
    intro p w w' h
    show Wertung.Verfeinert (g p w) (g p w')
    simp only [g]
    cases p.anhangZiffer.bind anhangArt with
    | some _ => exact Wertung.verfeinert_refl _
    | none => exact (irrefuehrendG_monoton_exakt p).1 w w' h
  have hge : ∀ p, Grundlagen.WertungSchnittstelle.Exakt (g p) := by
    intro p
    simp only [g]
    cases p.anhangZiffer.bind anhangArt with
    | some _ => exact fun w ho => (ho (show Wertung.ja ≠ Wertung.offen by decide)).elim
    | none => exact (irrefuehrendG_monoton_exakt p).2
  have hfix : ∀ p p' : Praktik, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert p p' → g p' = g p := by
    rintro p _ ⟨a, b, rfl, _, _⟩; rfl
  have hr : Grundlagen.WertungSchnittstelle.Monoton (fun p : Praktik => p.sonstWesentlichesFehlt) := by
    rintro p _ ⟨a, b, rfl, ha, _⟩; exact ha
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Einordnung.offen (F := einordnung)
    (fun p : Praktik => g p p.sonstWesentlichesFehlt)
    (fun p => match p.anhangZiffer.bind anhangArt with
      | some .irrefuehrend => .schwarzeListeIrrefuehrend
      | some .aggressiv => .schwarzeListeAggressiv
      | some .aggressivUndNichtig => .schwarzeListeBuchungsplattform
      | none => .irrefuehrend)
    (fun p => if aggressivNachAbs1 p then .aggressiv else if p.sonstUnlauter then .sonstUnlauter
      else .keinTatbestandErfuellt)
    (fun p => by
      unfold einordnung einordnungG
      simp only [g]
      cases p.anhangZiffer.bind anhangArt with
      | some a => cases a <;> rfl
      | none => cases irrefuehrendG p p.sonstWesentlichesFehlt <;> rfl)
    (Grundlagen.WertungSchnittstelle.Monoton.zerlegt hgm hfix hr)
    (Grundlagen.WertungSchnittstelle.Exakt.zerlegt hge hfix
      (fun p c h => ⟨{ p with sonstWesentlichesFehlt := c }, ⟨c, p.sorgfaltswidrig, rfl, h, Wertung.verfeinert_refl _⟩, rfl⟩))
    (fun p p' h => by
      obtain ⟨a, b, rfl, _, _⟩ := h; rfl)
    (fun p p' h => by
      obtain ⟨a, b, rfl, _, _⟩ := h; rfl)
    (fun p => by split <;> simp)
    (fun p => by split <;> (try split) <;> simp)
    (fun p hw => by
      have hne : p.anhangZiffer.bind anhangArt = none := by
        revert hw
        simp only [g]
        cases p.anhangZiffer.bind anhangArt <;> simp
      simp only [hne]
      split <;> (try split) <;> simp)

/-- **Satz (Monotonie, `einordnung`):** Aus `einordnung_monoton_exakt`. -/
theorem einordnung_monoton : Grundlagen.WertungSchnittstelle.Monoton einordnung := einordnung_monoton_exakt.1

/-- **Satz (Exaktheit, `einordnung`):** Aus `einordnung_monoton_exakt`. -/
theorem einordnung_exakt : Grundlagen.WertungSchnittstelle.Exakt einordnung := einordnung_monoton_exakt.2

/-- **Satz (Vollständigkeit, `einordnung`, Schnittstelle):** Sind beide Wertungen entschieden, ist die Einordnung nie `offen`. -/
theorem einordnung_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig einordnung :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig praktik_entschieden_stabil einordnung_exakt

/-- Hilfssatz: Der Unterlassungsanspruch als Produkt aus der Unlauterkeit (hängt an `sonstWesentlichesFehlt`) und dem übrigen Teil
    (hängt an `sorgfaltswidrig`): `(u ∧ a) ∨ (u ∧ b) = u ∧ (a ∨ b)` gilt für Kleene (distributiv). -/
private theorem unterlassung_faktor (p : Praktik) :
    unterlassungsanspruchW p =
      Wertung.und (unlauterG p p.sonstWesentlichesFehlt)
        (Wertung.oder (Wertung.ofBool p.beeintraechtigtWettbewerb)
          (Wertung.oder (Wertung.ofBool (istAnhangPraktik p))
            (Wertung.und (Wertung.ofBool p.beeinflusstVerbraucher) p.sorgfaltswidrig))) := by
  unfold unterlassungsanspruchW anspruchZ1W anspruchZ2W unlauterW
  generalize unlauterG p p.sonstWesentlichesFehlt = u
  generalize p.sorgfaltswidrig = s
  cases u <;> cases s <;> cases p.beeintraechtigtWettbewerb <;> cases istAnhangPraktik p <;> cases p.beeinflusstVerbraucher <;>
    rfl

/-- **Satz (Monotonie, Exaktheit und Vollständigkeit, `unterlassungsanspruchW`, Schnittstelle):** Entscheidet man die beiden
    Wertungen, verfeinert sich der Unterlassungsanspruch, und er ist genau dann offen, wenn zwei Verfeinerungen verschieden
    ausgehen. Trotz zweier Vorkommen der Unlauterkeit (in Z 1 und Z 2) ist der Ausdruck exakt, weil er sich zu
    `Unlauterkeit ∧ (…)` zusammenfassen lässt (`Exakt.prod_und`, `Exakt.zerlegt`). -/
theorem unterlassungsanspruchW_monoton_exakt_vollstaendig :
    Grundlagen.WertungSchnittstelle.Monoton unterlassungsanspruchW ∧
    Grundlagen.WertungSchnittstelle.Exakt unterlassungsanspruchW ∧
    Grundlagen.WertungSchnittstelle.Vollstaendig unterlassungsanspruchW := by
  let g : Praktik → Wertung × Wertung → Wertung := fun p c =>
    Wertung.und (unlauterG p c.1)
      (Wertung.oder (Wertung.ofBool p.beeintraechtigtWettbewerb)
        (Wertung.oder (Wertung.ofBool (istAnhangPraktik p)) (Wertung.und (Wertung.ofBool p.beeinflusstVerbraucher) c.2)))
  have hfix : ∀ p p' : Praktik, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert p p' → g p' = g p := by
    rintro p _ ⟨a, b, rfl, _, _⟩; rfl
  have heq : unterlassungsanspruchW = fun p => g p (p.sonstWesentlichesFehlt, p.sorgfaltswidrig) :=
    funext fun p => unterlassung_faktor p
  have hex : Grundlagen.WertungSchnittstelle.Exakt unterlassungsanspruchW := by
    rw [heq]
    exact Grundlagen.WertungSchnittstelle.Exakt.zerlegt (g := g) (r := fun p => (p.sonstWesentlichesFehlt, p.sorgfaltswidrig))
      (fun p => Grundlagen.WertungSchnittstelle.Exakt.prod_und Wertung.verfeinert_refl Wertung.verfeinert_refl
        (unlauterG_monoton_exakt p).2
        (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _ (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _
          (Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung))))
      hfix (fun p c h => ⟨{ p with sonstWesentlichesFehlt := c.1, sorgfaltswidrig := c.2 }, ⟨c.1, c.2, rfl, h.1, h.2⟩, rfl⟩)
  refine ⟨?_, hex, Grundlagen.WertungSchnittstelle.Exakt.vollstaendig praktik_entschieden_stabil hex⟩
  rw [heq]
  exact Grundlagen.WertungSchnittstelle.Monoton.zerlegt (g := g) (r := fun p => (p.sonstWesentlichesFehlt, p.sorgfaltswidrig))
    (fun p c c' h => Wertung.und_mono ((unlauterG_monoton_exakt p).1 _ _ h.1)
      (Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono (Wertung.verfeinert_refl _)
        (Wertung.und_mono (Wertung.verfeinert_refl _) h.2))))
    hfix (by rintro p _ ⟨a, b, rfl, ha, hb⟩; exact ⟨ha, hb⟩)

/-- **Satz (Monotonie, Exaktheit und Vollständigkeit, `schadenersatzanspruchW`):** wie `unterlassungsanspruchW`, mit dem
    Verschulden als Tatsache (`Exakt.ofBool_und`). -/
theorem schadenersatzanspruchW_monoton_exakt_vollstaendig (v : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun p => schadenersatzanspruchW p v) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun p => schadenersatzanspruchW p v) ∧
    Grundlagen.WertungSchnittstelle.Vollstaendig (fun p => schadenersatzanspruchW p v) := by
  obtain ⟨hm, he, _⟩ := unterlassungsanspruchW_monoton_exakt_vollstaendig
  have hex : Grundlagen.WertungSchnittstelle.Exakt (fun p => schadenersatzanspruchW p v) :=
    Grundlagen.WertungSchnittstelle.Exakt.ofBool_und v he
  exact ⟨fun p p' h => Wertung.und_mono (Wertung.verfeinert_refl _) (hm p p' h), hex,
    Grundlagen.WertungSchnittstelle.Exakt.vollstaendig praktik_entschieden_stabil hex⟩

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Praktik` (`einordnung_vollstaendig`,
    `unterlassungsanspruchW_monoton_exakt_vollstaendig`, `schadenersatzanspruchW_monoton_exakt_vollstaendig`). -/
example :
    let p : Praktik := { sonstWesentlichesFehlt := .nein, sorgfaltswidrig := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden p ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (einordnung p) ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (unterlassungsanspruchW p) ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (schadenersatzanspruchW p true) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ sonstWesentlichesFehlt := .nein, sorgfaltswidrig := .nein } : Praktik) := ⟨by decide, by decide⟩
  exact ⟨h, einordnung_vollstaendig _ h, unterlassungsanspruchW_monoton_exakt_vollstaendig.2.2 _ h,
    (schadenersatzanspruchW_monoton_exakt_vollstaendig true).2.2 _ h⟩

/-- **Beispiel (offene Wertungen, AP 209c):** Eine Aufforderung zum Kauf ohne Versandkosten ist irreführend, auch bei offenem
    `sonstWesentlichesFehlt` (feststehend schlägt offen). Eine Praktik, die veranlasst und sonst nichts auslässt, hängt an der
    offenen Wertung: die Einordnung ist offen, die Unlauterkeit ist `ja`, wenn sie aggressiv ist, und sonst offen. Die
    Sorgfaltswidrigkeit entscheidet nur den Anspruch nach Z 2. -/
theorem einordnung_offen_beispiele :
    ({} : Praktik).sonstWesentlichesFehlt = .offen ∧ ({} : Praktik).sorgfaltswidrig = .offen ∧
    einordnung { veranlasstEntscheidung := true } = .offen ∧
    einordnung { veranlasstEntscheidung := true, sonstWesentlichesFehlt := .ja } = .irrefuehrend ∧
    einordnung { veranlasstEntscheidung := true, sonstWesentlichesFehlt := .nein } = .keinTatbestandErfuellt ∧
    einordnung { veranlasstEntscheidung := true, sonstWesentlichesFehlt := .nein, sonstUnlauter := true } = .sonstUnlauter ∧
    einordnung { veranlasstEntscheidung := true, beeintraechtigtFreiheit := true } = .offen ∧
    unlauterW { veranlasstEntscheidung := true } = .offen ∧
    unlauterW { veranlasstEntscheidung := true, beeintraechtigtFreiheit := true } = .ja ∧
    unlauterW { veranlasstEntscheidung := true, sonstUnlauter := true } = .ja ∧
    unlauterW { veranlasstEntscheidung := true, sonstWesentlichesFehlt := .nein } = .nein ∧
    unlauterW { anhangZiffer := some ⟨20, 0⟩ } = .ja ∧
    unlauterW { unrichtigeAngabe := true, veranlasstEntscheidung := true } = .ja ∧
    einordnung anzeigeOhneVersandkosten = .irrefuehrend ∧
    anspruchZ1W { veranlasstEntscheidung := true, beeintraechtigtWettbewerb := true } = .offen ∧
    anspruchZ1W { veranlasstEntscheidung := true, sonstUnlauter := true, beeintraechtigtWettbewerb := true } = .ja ∧
    anspruchZ1W { veranlasstEntscheidung := true, sonstUnlauter := true } = .nein ∧
    unterlassungsanspruchW { sonstUnlauter := true, beeinflusstVerbraucher := true } = .offen ∧
    unterlassungsanspruchW { sonstUnlauter := true, beeinflusstVerbraucher := true, sorgfaltswidrig := .ja } = .ja ∧
    unterlassungsanspruchW { sonstUnlauter := true, beeinflusstVerbraucher := true, sorgfaltswidrig := .nein } = .nein ∧
    unterlassungsanspruchW { sonstUnlauter := true, sorgfaltswidrig := .ja } = .nein ∧
    unterlassungsanspruchW { sonstUnlauter := true, beeintraechtigtWettbewerb := true } = .ja ∧
    unterlassungsanspruchW { anhangZiffer := some ⟨20, 0⟩ } = .ja ∧
    unterlassungsanspruchW { anhangZiffer := some ⟨32, 0⟩, beeinflusstVerbraucher := true } = .offen ∧
    unterlassungsanspruchW { veranlasstEntscheidung := true, beeinflusstVerbraucher := true, sorgfaltswidrig := .ja } = .offen ∧
    schadenersatzanspruchW { sonstUnlauter := true, beeinflusstVerbraucher := true, sorgfaltswidrig := .ja } true = .ja ∧
    schadenersatzanspruchW { sonstUnlauter := true, beeinflusstVerbraucher := true, sorgfaltswidrig := .ja } false = .nein ∧
    schadenersatzanspruchW { sonstUnlauter := true, beeinflusstVerbraucher := true } true = .offen := by
  decide

end AustrianLawLean.UWG.Geschaeftspraktik
