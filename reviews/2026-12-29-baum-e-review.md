# Review Entscheidungsbäume Thema E „Todesfall und Erbe“ (29. 12. 2026)

Unabhängiges Review von `baum-e` (Stand 304289220) gegen `origin/main`: drei Bäume, 14 Bilder. Geändert wurde nur diese Datei. Nichts gebaut, kein Lean-Lauf.
Normtexte (RIS, Fassung 29. 12. 2026), Rechtssätze und PNGs liegen unter `~/scratch/austrian-law-lean-btcat/baum/review-e/`.

**Zahlen:** K1: 7, K2: 9, K3: 12. **Vor dem PR sollten alle K1 behoben sein.**

K1 = falsche Aussage oder falscher Schluss, K2 = zu weit, ungedeckt oder fehlende wichtige Ausnahme, K3 = klein. „Belegt“ = am Normtext oder an einem Rechtssatz geprüft; „vermutet“ = meine Einschätzung. Zeilen: Lean-Dateien unter `AustrianLawLean/ABGB/`.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Geschiedene Ehegatten bekommen „Sie können Geld verlangen“ (belegt)
`pflichtteil-wer`, `DiagrammPflichtteil.lean:125` („Ehefrau, Ehemann oder eingetragen verpartnert **gewesen**?“) und `:176`.
§ 758 Abs 1 ABGB: Pflichtteil nur, „wenn ihr bei gesetzlicher Erbfolge ein Erbrecht zustünde“. § 746 Abs 1 und 2: nach Auflösung, oder bei Verfahren mit Aufteilungsvereinbarung, kein Erbrecht. Keines der vier Bilder fragt danach.
**Fall:** Vor fünf Jahren geschieden, der Ex-Mann stirbt, Testament zugunsten anderer. „Gewesen? ja“ → … → „Sie können Geld verlangen: die Hälfte Ihres gesetzlichen Erbteils“. Er ist null. Folge: verlorener Prozess mit Kosten.
**Vorschlag:** Frage „Sind Sie Kind, Enkel, Urenkel, oder waren Sie **beim Tod** verheiratet oder eingetragen verpartnert?“ und danach (nur für Ehe/Partnerschaft): „Lief beim Tod ein Scheidungsverfahren mit fertiger Vereinbarung über die Aufteilung?“ → „Dann haben Sie keinen Pflichtteil. Lassen Sie die Vereinbarung prüfen.“

### K1-2 Später geborenes Kind: „Dieses Geschenk zählt nicht“ (belegt)
`pflichtteil-schenkung` „g-damals“ → „nicht-damals“, `DiagrammPflichtteil.lean:161`: „Waren **Sie** zum Zeitpunkt des Geschenks schon anspruchsberechtigt (als Kind: die Person hatte schon ein Kind …)?“
§ 782 Abs 2: Schenkungen aus einer Zeit, „zu der er **ein** pflichtteilsberechtigtes Kind gehabt hat“. Es kommt nicht darauf an, ob der Verlangende schon geboren war. Das Modell sagt es richtig (`Schenkungsanrechnung.lean:260`).
**Fall:** Vater schenkt 2025 der Freundin eine Wohnung, hat damals schon eine Tochter. Der Sohn wird 2026 geboren, Tod 2026. Der Sohn (bzw. die Mutter für ihn) antwortet „sicher nein“ → „zählt nicht“. Er gibt die Hinzurechnung auf.
**Vorschlag:** „Hatte die verstorbene Person beim Schenken schon ein Kind (für Ehe- oder Partnerpersonen: waren Sie schon verheiratet oder verpartnert)?“

### K1-3 „Leben Kinder?“, „leben noch?“ fragt nach heute statt nach dem Todestag (belegt)
`erbe-partner` „p-kinder“, „p-eltern“ (`DiagrammErbfolge.lean:144`, `:146`), `erbe-ohne-partner` `:154`, `:156`, `erbe-ferner`, `pflichtteil-wer` „p-enkel“ (`DiagrammPflichtteil.lean:126`: „lebt noch der Elternteil“).
§ 536 Abs 1, § 537 Abs 1: Das Erbrecht entsteht mit dem Tod; wer den Verstorbenen überlebt und dann stirbt, vererbt es weiter.
**Fall:** Kinderloser stirbt, Ehefrau und Mutter überleben; die Mutter stirbt drei Monate später. Die Witwe fragt danach: „keiner“ → „erbt alles“. Richtig: fünf Sechstel zu ein Sechstel an die Erben der Mutter (bei beiden Eltern lebend ein Drittel). Ebenso beim Enkel: Lebte der Elternteil beim Tod und ist inzwischen gestorben, liest der Enkel „Sie können Geld verlangen: die Hälfte **Ihres** gesetzlichen Erbteils“, den er nicht hat.
**Vorschlag:** überall „Haben **beim Tod** Kinder … gelebt?“, „Wie viele Elternteile haben die Person überlebt?“, „… und hat der Elternteil beim Tod noch gelebt?“. Kasten-Hinweis: „Wer erst danach gestorben ist, zählt; sein Anteil geht an seine Erben.“

### K1-4 Unbedingte Erklärung: Vermächtnisse fehlen (belegt)
`erbschaft-erklaeren` „h-schuld“, `DiagrammErbschaft.lean:121` und `:158`; Seite `erbschaft-diagramm.md:34`.
§ 801: Der unbedingt Erklärende haftet allen Gläubigern „und allen **Vermächtnisnehmern** für ihre Vermächtnisse …, selbst wenn die Verlassenschaft … nicht hinreicht“.
**Fall:** Keine Schulden, aber Testament mit 80 000 € Vermächtnis bei 50 000 € Vermögen. „Sicher keine Schulden? ja“ → „Unbedingt ist möglich … auch für Schulden, die erst später auftauchen“. Wer unbedingt erklärt, zahlt 30 000 € aus Eigenem. Auch Pflichtteile laden so ein.
**Vorschlag:** Frage „… keine Schulden, **keine Vermächtnisse und keine Pflichtteilsansprüche** gibt?“; Kasten „… für alle Schulden, **Vermächtnisse und Pflichtteile**, auch für solche, die erst später auftauchen.“ Seite gleich.

### K1-5 Bedingt: „höchstens“ ohne Gläubigeraufforderung (belegt am Wortlaut; Rechtsprechung zu § 815 nicht gelesen)
`erbschaft-erklaeren` „bedingt“ `DiagrammErbschaft.lean:159`; `erbschaft-vorher` „verwalten“ `:167`; Seite `:35`.
§ 815: „Wenn der Erbe **die Aufforderung unterlässt** oder nur einige Gläubiger befriedigt …, haftet der Erbe diesen Gläubigern, ungeachtet einer bedingten Erbantrittserklärung, mit seinem ganzen Vermögen“ (für den Betrag, den sie sonst bekommen hätten).
Der Kasten rät, nicht zu zahlen, „bevor alle Gläubiger bekannt sind“, sagt aber nicht, wie (§ 813, Gläubigeraufforderung). Die Seite nennt nur die Bevorzugung. „Verwalten“ erlaubt das Verwalten ohne jede Warnung.
**Fall:** Bedingt erklärt; der Erbe wartet ein paar Wochen, hält die Gläubiger für bekannt und zahlt Handwerker und Bank. Später meldet sich ein Gläubiger, der Nachlass ist leer. Haftung mit eigenem Vermögen.
**Vorschlag:** „Dann haften Sie **grundsätzlich** höchstens mit dem, was geerbt wird. Ausnahme: Zahlen Sie erst, nachdem das Gericht alle Gläubiger aufgerufen hat (Gläubigeraufforderung beim Notar beantragen).“ In „verwalten“ ebenso.

### K1-6 Wohnung im gemeinsamen Wohnungseigentum fehlt ganz (belegt)
`erbe-wohnung`, `DiagrammErbfolge.lean:185–222` (bes. `:219`); `erbe-partner`; Seite `erbfolge-diagramm.md`.
§ 14 Abs 1 Z 1 WEG: Der Anteil des verstorbenen Eigentümerpartners geht „von Gesetzes wegen unmittelbar ins Eigentum des überlebenden Partners über“, „unter Ausschluss sonstigen Erwerbs von Todes wegen“. Partner können auch Unverheiratete sein. Z 2: Verzicht nur innerhalb einer vom Verlassenschaftsgericht gesetzten Frist. Abs 2: Der Überlebende zahlt die Hälfte des Verkehrswerts, Abs 3 mit Ausnahmen.
**Fälle:** (a) Unverheiratetes Paar, Wohnung je zur Hälfte, erst zwei Jahre zusammen. „nein“ → „Dieses Recht haben Sie nicht. Wohnen Sie zur Miete …“. Tatsächlich geht die Hälfte auf die überlebende Person über. (b) Ehepaar mit Eigentümerpartnerschaft: „Die Kinder teilen zwei Drittel“ stimmt für die Wohnungshälfte nicht. (c) Niemand liest etwas von Übernahmspreis oder Verzichtsfrist.
**Vorschlag:** Vor „w-selbst“ fragen: „Gehörte die Wohnung Ihnen beiden gemeinsam (Wohnungseigentum im Grundbuch)?“ → „Dann gilt eigenes Recht: Die andere Hälfte geht auf Sie über, meist gegen Zahlung. Verzichten geht nur innerhalb der Frist des Gerichts. Fragen Sie sofort den Notar.“ Hinweis in Bild 2 und auf der Seite.

### K1-7 „Die Enterbung gilt nicht mehr“ zu weit (belegt)
`pflichtteil-enterbt` „e-wid“, `DiagrammPflichtteil.lean:136`, `:177`: „Später zurückgenommen (neues Testament, neue Zuwendung an Sie)?“ → „Dann gilt die Enterbung nicht mehr.“
§ 773 Abs 1: Widerruf „durch die nachträgliche **letztwillige** Bedenkung … oder durch den Widerruf der letztwilligen Verfügung, welche die Enterbung anordnet“. § 772 Abs 1: Enterbung auch „stillschweigend durch Übergehung“.
**Fälle:** Nach der Enterbung ein Geldgeschenk zu Lebzeiten („neue Zuwendung“) → Kasten falsch. Neues Testament, das die Tochter wieder übergeht: die Enterbung kann stillschweigend fortbestehen (vermutet; bei Vorliegen des Grundes wird die Ursächlichkeit vermutet, § 774 Abs 2).
**Vorschlag:** „Hat die Person Sie **später in einem Testament bedacht** oder die Enterbung widerrufen?“; Kasten „Dann ist die Enterbung wohl widerrufen. …“. Gehören Zweifel dazu, führt „nein oder weiß nicht“ ohnehin weiter.

## K2: zu weit, ungedeckt oder fehlende Ausnahme

1. **Ungeborenes Kind** (belegt; `erbe-partner`, `erbe-ohne-partner`): § 732 „mögen sie zu seinen Lebzeiten oder **nach seinem Tod geboren** sein“, § 22. Eine schwangere Witwe ohne weitere Kinder liest „nein“ → „erbt alles“ oder „zwei Drittel“. Vorschlag in der Frage: „(auch ein noch nicht geborenes)“.
2. **Bauernhof** (belegt am § 751, Sondergesetze nicht gelesen): „Abweichungen … insbesondere für land- und forstwirtschaftliche Betriebe, sind gesondert geregelt.“ Weder Bild noch Seite erwähnen das; „zu gleichen Teilen“ kann für den Hof falsch sein. Vorschlag: Hinweis in Bild 1 oder auf der Seite: „Bauernhof oder Forstbetrieb: eigenes Erbrecht, Notar fragen.“
3. **„Warten Sie auf die Aufforderung“** (belegt; `erbschaft-frist` „warten“, `DiagrammErbschaft.lean:136`, `:166`): Unbekannte Erben werden nur öffentlich aufgerufen, Frist **sechs Monate**; dann kann ohne sie eingeantwortet werden (§ 158 AußStrG). Der Weg gilt auch für „weiß nicht“ (Brief bekommen, unklar was). Außerdem verlangt § 157 Abs 1 nur eine nachweisliche Aufforderung, nicht „schriftlich“. Vorschlag: „Weiß der Notar von Ihnen nicht, melden Sie sich **jetzt**. Haben Sie Post bekommen und sind unsicher, rufen Sie an.“
4. **Mietwohnung: Frist ohne Folge** (belegt; `erbe-wohnung` „kein-wohnrecht“, „lg-wohnung“, `:219`, `:222`): § 14 Abs 2 MRG: Wer nicht binnen 14 Tagen ablehnt, tritt ein und haftet für Mietzins und **alte Rückstände**. Die Kästen nennen nur „eine Frist von 14 Tagen“; der Ehegatten-Kasten (`:221`) nennt sie gar nicht. Vorschlag: „Sind Sie eintrittsberechtigt und sagen nicht binnen 14 Tagen ab dem Tod ab, sind Sie Mieter und haften auch für offene Miete.“ In alle drei Kästen.
5. **Erwachsenenvertretung** (belegt; `erbschaft-erklaeren` „h-schutz“ `:119`, `erbschaft-ausschlagen`): § 258 Abs 4 mit § 167 Abs 3 gilt für **jede** Erwachsenenvertretung, auch die gesetzliche und gewählte. Die Frage nennt nur „gerichtliche“; der Sohn als gesetzlicher Vertreter landet bei „Schlagen Sie … aus“, ohne Gericht. Umgekehrt braucht die **bedingte** Erklärung nicht immer eine Genehmigung (§ 167 Abs 3 nennt unbedingte Annahme und Ausschlagung), der Kasten sagt „Das Gericht muss zustimmen“ ohne Einschränkung.
6. **„Das Geschenk zählt, egal wie alt“** (belegt; `:185`): § 785: Erlass der Anrechnung (letztwillig oder schriftlich) lässt das Geschenk beim Beschenkten selbst weg. Der Autor nennt das im Bericht, der Kasten nicht. Wer das eigene Geschenk prüft, liest „zählt“. Vorschlag: „Außer für die beschenkte Person selbst, wenn ihr die Anrechnung erlassen wurde.“
7. **Verzicht „(Notariatsakt)“** (belegt; `pflichtteil-wer` `:128`): § 551 Abs 1 erlaubt auch das **gerichtliche Protokoll**. Wer so verzichtet hat, antwortet „nein“ und liest „Sie können Geld verlangen“. Vorschlag: „(beim Notar oder vor Gericht)“.
8. **Lebensgefährten** (§ 748 belegt, Wohnrecht vermutet): (a) „oder bei gewichtigem Grund getrennt“ lässt die verlangte „besondere Verbundenheit“ (§ 748 Abs 2) weg, der Kasten sagt „erbt alles“. (b) `erbe-wohnung`: „**Waren** Sie verheiratet? ja → aufgelöst → Dieses Recht haben Sie nicht“. Wer nach der Scheidung wieder drei Jahre als Lebensgefährtin im Haushalt lebte, verliert so den Weg zu § 745 Abs 2 (das Modul-Beispiel `hausrat_lebensgefaehrte` rechnet ihr den Hausrat zu). Vorschlag: „Waren Sie **beim Tod** verheiratet …?“
9. **„Verwalten, mit anderen Miterben gemeinsam“** (belegt; `:167`): § 810 Abs 2: Bis alle erklärt haben, brauchen auch Verwaltung und Vertretung außerhalb des ordentlichen Betriebs das Gericht, nicht nur Verkäufe; Abs 3: bei erwartetem Inventar erst nach Aufnahme. Vorschlag: „Alles Außergewöhnliche, auch Verkäufe, braucht das Gericht.“

## K3: klein

1. `DiagrammErbschaft.lean:17`: RS0007926 („bis zur Rechtskraft der Einantwortung“) wird als Stütze genannt, ist aber alte Rechtslage; § 164 AußStrG: nur bis das Gericht an den Beschluss gebunden ist. Der Kasten folgt richtig dem Gesetz, der Modulkopf nicht.
2. `soAusschlagen` „schriftlich“: auch mündlich zu Protokoll mit eigener Unterschrift (RS0005936). „Schriftlich oder zu Protokoll, unterschrieben“. Zusatz: Schlagen Kinder ihretwegen aus, braucht es bei Minderjährigen das Gericht.
3. `gebunden`: „oder ändern“: bedingt auf unbedingt verbietet § 806 nicht (harmlos, aber zu weit).
4. Seite `erbschaft-diagramm.md:5`: „Erst die Erklärung beim Notar macht Sie zum Erben“: § 797 Abs 1: erworben wird in der Regel durch die Einantwortung.
5. „Geschwister, Nichten oder Neffen?“ (Bild 3) und „Cousins oder deren Kinder?“ (Bild 4): Die Linien reichen weiter (Großnichten, Enkel von Cousins; §§ 735, 738). „oder deren Nachkommen“.
6. Adoptierte Verstorbene: § 199 Abs 2 und 3 (Wahleltern gehen leiblichen Eltern vor) fehlt bei „Wie viele Elternteile“. Seltener Fall.
7. Seite Pflichtteil: Auskunftsanspruch (§ 786) fehlt; auch ein Hinweis, dass Stiftungen als Geschenk zählen und ein Fruchtgenussvorbehalt die Zweijahresfrist nicht aufhält (RS0133711), ein voller Änderungsvorbehalt bei Stiftungen schon (RS0135236).
8. `minder-offen`: Das eigene Modell kennt zwei Maßstäbe (RS0133874: in der Regel 20 Jahre; RS0142811: bis zum Tod), die Frage nicht. Ein Satz auf der Seite genügt.
9. `anspruch`: „Zahlbar ab 1 Jahr“ ohne die letztwillige Stundung bis fünf Jahre (§ 766; Seite nennt sie). Auch § 777 (notwendiger Unterhalt für Enterbte) fehlt.
10. „Was bewiesen ist“ (Erbfolge): `ohnePartner_wie_modell` prüft bei „Elternteil und Geschwister“ und „Geschwister“ nur `hatErben` bzw. die Modellfunktion, nicht die Hälften im Kasten; `dritte`/`vierte` ebenso. „Die Anteile neben Ehegatten und die Reihenfolge“ stimmt, mehr nicht.
11. `alt`-Kästen: keine Dauer genannt (30 Jahre ab Tod, § 1487a; Übergang § 1503 Abs 7 Z 9), Erbfolge-`alt` auch keine laufende Frist.
12. Fristenseite (`site/fristen.md:587 ff`): Pflichtteil und Erbantritt stehen richtig. Es fehlen die sechs Monate des § 158 AußStrG, die Erbschaftsklage bzw. „besseres Recht nach Einantwortung“ (§ 1487a, 3/30 Jahre; der Baum sagt nur „danach nur mit Klage“, ohne Frist) und die Verzichtsfrist nach § 14 WEG.

Links: die relativen Links der neuen Seiten werden von `site/build.py` aufgelöst; keinen toten Link gefunden (Webseite nicht gebaut).

## Antworten auf die Zweifel

1. **Kurze Frist beim Pflichtteil frühestens ein Jahr nach dem Tod:** **Ja.** 2 Ob 117/21a im Volltext gelesen (Rz 20, 23); der Rechtssatz RS0133859 wurde laut RIS auch in 2 Ob 223/22s und 2 Ob 214/22t angewandt, und RS0134241 (2 Ob 214/22t) überträgt § 765 Abs 2 auf den Anspruch gegen den Beschenkten. Der Kasten „noch nicht um“ ist damit auch für Geschenke sicher. Die beiläufige Aussage zur Stundung ist nur obiter; das Bild verlässt sich nicht darauf (**Ja**). Die Aussage der Seite, die Klage dürfe früher eingebracht werden, trägt Rz 16 (2 Ob 49/19y).
2. **Übrige Rechtssätze:** RS0133335 **Ja**; RS0133712 **Ja** (verlangt endgültigen, unwiderruflichen Übergang); RS0135236 **Ja** (Stiftung mit vollem Änderungsvorbehalt, im Bild nicht erkennbar); RS0125147 **Ja**; RS0007926 **Nein** als Stütze für das geltende Recht (K3-1); RS0005936 **Ja** für „Protokoll nur mit Unterschrift“, **Nein** für „schriftlich“ als einzige Form; RS0012315 **Ja**; RS0133859 **Ja**; RS0133711 **Ja**; RS0134927 **Ja** (nur Wohnrecht, ein Senat).
3. **Enterbung, Minderung, Erklärungsfrist nur „offen“:** **Ja**, mit Ausnahme K1-7.
4. **Todesfälle vor 2017 nur „offen“:** Richtig vorsichtig; das alte Recht habe ich ebenfalls nicht geprüft (**Offen**). Frist und nächster Schritt: Pflichtteil nennt „Frist, sofort zum Anwalt“, Erbfolge nur Notar/Anwalt (K3-11).
5. **Schenkungssatz gilt nicht für Beschenkte und Erben:** **Ja**, stimmt, steht aber nicht im Kasten (K2-6). Den Fehler K1-2 findet der Satz nicht, weil `lageAus` die Modellfelder statt der Kastenfrage belegt.

## Geprüft und in Ordnung

- Quoten: neben Kindern 1/3, beiden Eltern 2/3, einem Elternteil 5/6 (Eltern je 1/6), sonst alles (§ 744); Eintritt, Halbgeschwister, Urgroßeltern (§§ 732 bis 741); Staat zuletzt (§ 750).
- § 746 (Scheidung, anhängiges Verfahren) in Bild 2; § 745 Abs 1 und 2 samt Jahresfrist; Modul `VorausvermaechtnisHausrat` Satz für Satz (§ 745, § 1503 Abs 7 Z 2); RS0135541 (Kunstwerke).
- Pflichtteil: Berechtigte, Hälfte, Beispiele 1/2, 1/6, 1/3, 1/4; § 774 Beweislast; § 776 Abs 1 und 2; § 783; § 784 (bis auf „ohne Schmälerung des Stammvermögens“, verkürzt); § 789.
- § 806 Unwiderruflichkeit, § 807, § 808 Abs 2 (kein Vorbehalt), § 157 AußStrG vier Wochen und ein Jahr, § 153 (5 000 €) und § 154 AußStrG (Voraussetzungen der Überlassung).
- Bilder als PNG angesehen (mit `dot` aus den `.dot`-Dateien): lesbar; SVG-Breiten höchstens 775 pt.

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate; die Sätze nur gelesen.
- Haftung der Übernehmer nach § 153 Abs 2 AußStrG (eine Stichwortsuche fand nichts Verwertbares, das heißt nicht, dass es nichts gibt).
- EuErbVO Art 21, 22; Anerbengesetze; das Recht vor 2017; Rechtsprechung zu § 815 und zum Fortwirken der stillschweigenden Enterbung.
- Webseite nicht im Browser angesehen.
