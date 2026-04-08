module ApplicationHelper
	def sweetalert_error(title, message, options = {})
    <<~HTML.html_safe
      <script>
        Swal.fire({
          icon: 'error',
          title: '#{title}',
          text: '#{message}',
          confirmButtonText: '#{options[:persistent] || "OK"}'
        });
      </script>
    HTML
  end
end
