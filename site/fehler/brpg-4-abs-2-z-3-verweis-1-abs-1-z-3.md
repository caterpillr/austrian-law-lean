---
titel: BRPG § 4 Abs 2 Z 3 verweist für die Teilprüfung „Lebende Fremdsprache“ auf § 1 Abs 1 Z 3 statt auf § 3 Abs 1 Z 3
bestimmung: § 4 Abs 2 Z 3 Berufsreifeprüfungsgesetz (BRPG)
art: Verweis auf das falsche Ziel (mutmaßlich ein Redaktionsversehen seit der Stammfassung)
issue: 1052
modul: AustrianLawLean/BRPG/Pruefung.lean
kurz: Z 3 nennt „§ 1 Abs. 1 Z 3“ (dort die Schulen mit mindestens dreijähriger Dauer als Zugangsvoraussetzung); die Fremdsprache steht in § 3 Abs 1 Z 3.
---

## Wortlaut vorher und nachher

Der Verweis steht in jeder Fassung von § 4 gleich (Fassungsliste im RIS, Gesetzesnummer 10010064): Stammfassung BGBl. I Nr. 68/1997 (`NOR12127300`, 1. September 1997 bis 31. Dezember 1997), BGBl. I Nr. 21/1998 (`NOR12127787`), BGBl. I Nr. 52/2000 (`NOR40009435`), BGBl. I Nr. 91/2005 (`NOR40067461`), BGBl. I Nr. 118/2008 (`NOR40100903`) und die heutige Fassung BGBl. I Nr. 47/2017 (`NOR40192070`). Ein „vorher“ und „nachher“ gibt es daher nicht.

> § 4 Abs. 2 Z 3 (alle Fassungen): „die Wahl, ob die Teilprüfung „Lebende Fremdsprache“ (§ 1 Abs. 1 Z 3) schriftlich oder mündlich abgelegt wird,“

> § 3 Abs. 1 Z 3 (`NOR40192069`, heute): „Lebende Fremdsprache: nach Wahl des Prüfungskandidaten eine fünfstündige schriftliche Klausurarbeit oder eine mündliche Prüfung mit den Anforderungen einer Reifeprüfung einer höheren Schule;“

> § 1 Abs. 1 Z 3 (Fassung BGBl. I Nr. 118/2008, `NOR40100901`): „mindestens dreijährige mittlere Schule,“. Heute (`NOR40275529`, in Kraft seit 19. Februar 2026) steht dort „mindestens dreijährige a) mittlere Schule oder b) Schule nach einem vom zuständigen Bundesminister genehmigten oder erlassenen Organisationsstatut, […]“.

## Was ungereimt ist

Die Teilprüfung „Lebende Fremdsprache“ regelt § 3 Abs 1 Z 3. § 1 Abs 1 Z 3 nennt eine Zugangsvoraussetzung (heute die mindestens dreijährige mittlere Schule oder eine dort unter lit. b genannte Schule) und enthält keine Teilprüfung. In der Stammfassung hatte § 1 Abs 1 (`NOR12127297`) überhaupt keine Ziffern, sondern bestand aus einem einzigen Satz („Personen ohne Reifeprüfung, die eine Lehrabschlußprüfung erfolgreich abgelegt oder eine mindestens dreijährige mittlere Schule […]“); der Verweis ging dort ins Leere. In der Fassung BGBl. I Nr. 118/2008 (`NOR40100901`) gliedert § 1 Abs 1 in Ziffern, und Z 3 ist die mittlere Schule: Der Verweis geht dort auf das falsche Ziel. Die beiden Fassungen von § 1 dazwischen (BGBl. I Nr. 52/2000, `NOR40009433`, und BGBl. I Nr. 91/2005, `NOR40067458`) wurden nicht gelesen; wann die Ziffern eingeführt wurden, ist daher nicht belegt. Die Nachbarziffern verweisen auf § 3: Z 2 auf „§ 3 Abs. 1 Z 1 bis 3“ (in der Stammfassung), Z 4 auf „§ 3 Abs. 1 Z 4“. Gemeint ist deshalb mutmaßlich § 3 Abs 1 Z 3. Das ist ein Schluss aus dem Zusammenhang, keine Aussage der Materialien.

## Aussage der Materialien

Die Materialien wurden auf parlament.gv.at gelesen (https://www.parlament.gv.at/dokument/XX/I/752/fnameorig_139627.html). Der Ausschussbericht 752 der Beilagen XX. GP (Unterrichtsausschuss, 5. Juni 1997, zu den Anträgen 459/A und 460/A) enthält den Entwurf mit demselben Wortlaut in § 4 Abs 2 Z 3 („(§ 1 Abs. 1 Z 3)“) und in § 1 Abs 1 einen einzigen Satz ohne Ziffern. Die Erläuterungen „Zu § 4“ sagen zur Wahl zwischen schriftlicher und mündlicher Prüfung (Abs 2 Z 3) nichts. Zu Abs 2 sagen sie: „Die Absätze 1, 2 und 4 orientieren sich an bewährten Regelungen für Externistenprüfungen.“ Danach folgen nur Sätze zu den Angaben zum Fachbereich (Abs 2 Z 4) und zum Mindestalter (Abs 3). Der Allgemeine Teil nennt als Leistungsbereich „Schriftliche Klausurarbeit oder mündliche Prüfung in Lebender Fremdsprache im Niveau einer berufsbildenden höheren Schule.“ Dass die Wahl zur Teilprüfung nach § 3 gehört, ergibt sich aus dem Zusammenhang.

Rechtsprechung: für diese Seite nicht abgefragt. Von § 1 wurden nur die Fassungen `NOR12127297`, `NOR40100901` und `NOR40275529` gelesen, nicht die dazwischen liegenden; dass der Verweis in § 4 unverändert blieb, ist für alle sechs Fassungen von § 4 belegt.

## Was das Modell tut

Das Modell (`AustrianLawLean/BRPG/Pruefung.lean`) führt die Teilprüfung „Lebende Fremdsprache“ als § 3 Abs 1 Z 3 (etwa beim Entfall nach § 3 Abs 2). Die Wahl zwischen schriftlicher und mündlicher Prüfung bildet es nicht ab (dort unter „Nicht modelliert“: Form der Teilprüfungen); § 4 Abs 2 Z 3 und sein Verweis haben im Modell daher keine Folge. Der Wortlaut des Gesetzes bleibt „§ 1 Abs. 1 Z 3“ und wird nicht überschrieben. Die zweite Stelle des Issues (§ 3 Abs 2 mit „Abs. 1 Z 4 und Abs. 3 Z 2“) ist kein Gegenstand dieser Seite: Nach dem Initiativantrag 2017/A und dem Ausschussbericht 1580 BlgNR XXV. GP ist der Verweis „Abs. 3 Z 2“ dort gewollt (siehe `AustrianLawLean/BRPG/Pruefung.lean`, Abschnitt „Materialien“).
