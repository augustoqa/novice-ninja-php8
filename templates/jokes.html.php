<div class="jokelist">
	<ul class="categories">
		<?php foreach ($categories as $category): ?>
		<li><a href="/joke/list/<?= $category->id ?>"><?= $category->name ?></a></li>
		<?php endforeach ?>
	</ul>

	<div class="jokes">
		<p><?= $totalJokes ?> jokes have been submitted to the Internet Joke Database.</p>
		<?php foreach ($jokes as $joke): ?>
		<blockquote>
			<div class="joke">
			<?= (new \Ninja\Markdown($joke->joketext))->toHtml() ?>
			</div>

			<div class="author">
				<?php $date = new DateTime($joke->jokedate); ?>
				(by <a href="mailto:<?= htmlspecialchars($joke->getAuthor()->email, ENT_QUOTES, 'UTF-8') ?>">
					<?= htmlspecialchars($joke->getAuthor()->name, ENT_QUOTES, 'UTF-8') ?>
				</a> on <?=$date->format('jS F Y')?>)
			</div>

				<div class="actions">
				<?php if ($user): ?>
					<?php if (empty($joke) || $user->isTheAuthor($joke->authorid)
							|| $user->hasPermission(\Ijdb\Entity\Author::EDIT_JOKE)): ?>
					<a href="/joke/edit/<?=$joke->id?>">Edit</a>
					<?php endif; ?>

					<?php if ($user->isTheAuthor($joke->authorid)
							|| $user->hasPermission(\Ijdb\Entity\Author::DELETE_JOKE)): ?>
					<form action="/joke/delete" method="post">
						<input type="hidden" name="id" value="<?= $joke->id ?>">
						<input type="submit" value="Delete">
					</form>
					<?php endif; ?>
				<?php endif; ?>
				</div>
		</blockquote>
		<?php endforeach ?>

		Select page:
		<?php 
		// Calculate the number of pages
		$numPages = ceil($totalJokes/10);

		$sectionCategoryUrl = $categoryId ? "/{$categoryId}/" : "";

		// Display a link for each page
		for ($i=1; $i <= $numPages; $i++):
			if ($i == $currentPage):
		?>
			<a class="currentpage" href="/joke/list<?= $sectionCategoryUrl ?>?page=<?=$i?>">
				<?=$i?>		
			</a>
			<?php else: ?>
			<a href="/joke/list<?= $sectionCategoryUrl ?>?page=<?=$i?>">
				<?=$i?>		
			</a>
			<?php endif; ?>
		<?php endfor; ?>
	</div>
</div>